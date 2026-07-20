#!/usr/bin/env bash

set -euo pipefail

VERSION="${1:-0.33.0}"
RUNTIME_DIR="${JUDO_FRONTEND_RUNTIME_DIR:?Set JUDO_FRONTEND_RUNTIME_DIR to the judo-frontend-runtime checkout}"
OUTPUT_DIR="${2:-${PWD}/target/frontend-runtime-packs/${VERSION}}"

if [[ ! "${VERSION}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Invalid runtime version: ${VERSION}" >&2
    exit 2
fi
if [[ ! -f "${RUNTIME_DIR}/packages/test-ids/package.json" ]]; then
    echo "Invalid judo-frontend-runtime checkout: ${RUNTIME_DIR}" >&2
    exit 2
fi
if [[ -n "$(find "${OUTPUT_DIR}" -maxdepth 1 -name '*.tgz' -print -quit 2>/dev/null)" ]]; then
    echo "Pack directory is not empty: ${OUTPUT_DIR}" >&2
    exit 2
fi

mkdir -p "${OUTPUT_DIR}"
OUTPUT_DIR=$(cd "${OUTPUT_DIR}" && pwd)
WORK_DIR=$(mktemp -d "${TMPDIR:-/tmp}/judo-runtime-pack.${VERSION}.XXXXXX")
trap 'rm -rf -- "${WORK_DIR}"' EXIT

(cd "${RUNTIME_DIR}" && pnpm -r --if-present build)

for package_json in "${RUNTIME_DIR}"/packages/*/package.json; do
    package_dir=$(dirname "${package_json}")
    package_name=$(basename "${package_dir}")
    package_work_dir="${WORK_DIR}/${package_name}"
    cp -R "${package_dir}" "${package_work_dir}"

    node - "${package_work_dir}/package.json" "${VERSION}" <<'NODE'
const fs = require('fs');
const [file, version] = process.argv.slice(2);
const pkg = JSON.parse(fs.readFileSync(file, 'utf8'));

pkg.version = version;
// publish.yml still owns the full test and provenance gate.
if (pkg.scripts) delete pkg.scripts.prepare;
for (const group of ['dependencies', 'devDependencies', 'peerDependencies', 'optionalDependencies']) {
  for (const [name, dependencyVersion] of Object.entries(pkg[group] ?? {})) {
    if (dependencyVersion.startsWith('workspace:')) pkg[group][name] = version;
  }
}
fs.writeFileSync(file, `${JSON.stringify(pkg, null, '\t')}\n`);
NODE

    (cd "${package_work_dir}" && npm pack --silent --pack-destination "${OUTPUT_DIR}" >/dev/null)
done

node - "${OUTPUT_DIR}" "${VERSION}" <<'NODE'
const childProcess = require('child_process');
const fs = require('fs');
const path = require('path');
const [outputDir, version] = process.argv.slice(2);
const packs = fs.readdirSync(outputDir).filter(file => file.endsWith('.tgz'));

if (packs.length !== 16) throw new Error(`Expected 16 runtime packs, found ${packs.length}`);
for (const pack of packs) {
  const manifest = JSON.parse(childProcess.execFileSync(
    'tar', ['-xOf', path.join(outputDir, pack), 'package/package.json'], { encoding: 'utf8' }
  ));
  if (manifest.version !== version) throw new Error(`${pack}: expected ${version}, got ${manifest.version}`);
  for (const [name, dependencyVersion] of Object.entries(manifest.dependencies ?? {})) {
    if (name.startsWith('@judo/') && name !== '@judo/idem' && dependencyVersion !== version) {
      throw new Error(`${pack}: expected ${name}@${version}, got ${dependencyVersion}`);
    }
  }
}
NODE

echo "Packed 16 @judo runtime packages at ${OUTPUT_DIR}"
