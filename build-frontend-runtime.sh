#!/usr/bin/env bash
set -euo pipefail

MODEL="${1:-RelationTest}"
MODEL_DIR="models/${MODEL}"

if [[ ! -f "${MODEL_DIR}/pom.xml" ]]; then
    echo "Unknown model: ${MODEL}" >&2
    exit 2
fi

if [[ -z "${JAVA_HOME:-}" && -x /opt/homebrew/opt/openjdk@21/bin/java ]]; then
    export JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
    export PATH="/opt/homebrew/opt/openjdk@21/bin:${PATH}"
fi

JAVA_MAJOR=$(java -version 2>&1 | sed -nE '1s/.*version "([0-9]+).*/\1/p')
if [[ "${JAVA_MAJOR}" != "21" ]]; then
    echo "Java 21 is required (found: ${JAVA_MAJOR:-none})" >&2
    exit 2
fi

MVN=(./mvnw --fail-fast --no-transfer-progress -DvalidateChecksum=false)
SKIPS=(
    -DskipBackendModels=true
    -DskipSchema=true
    -DskipSDK=true
    -DskipKaraf=true
    -DskipDocker=true
    -DskipFrontendReact=true
    -DskipE2E=true
    -DskipSchemaCli=true
    -DskipSchemaDocker=true
)

echo "Generating frontend-runtime application for ${MODEL}..."
"${MVN[@]}" -f "${MODEL_DIR}/pom.xml" clean generate-sources \
    -DgenerateApplication=true \
    -DskipApplicationBuild=true

echo "Installing ${MODEL} model artifact..."
"${MVN[@]}" -f "${MODEL_DIR}/pom.xml" install \
    -DskipApplicationBuild=true

if [[ -n "${JUDO_RUNTIME_PACK_DIR:-}" ]]; then
    if [[ ! -d "${JUDO_RUNTIME_PACK_DIR}" ]]; then
        echo "Runtime pack directory does not exist: ${JUDO_RUNTIME_PACK_DIR}" >&2
        exit 2
    fi

    node - "${MODEL_DIR}/application/frontend-runtime" "${JUDO_RUNTIME_PACK_DIR}" <<'NODE'
const fs = require('fs');
const path = require('path');
const childProcess = require('child_process');
const [runtimeRoot, packDir] = process.argv.slice(2);
const packageFiles = [];
const localPacks = Object.fromEntries(fs.readdirSync(packDir)
  .filter(file => file.endsWith('.tgz'))
  .map(file => {
    const manifest = JSON.parse(childProcess.execFileSync(
      'tar', ['-xOf', path.join(packDir, file), 'package/package.json'], { encoding: 'utf8' }
    ));
    return [manifest.name, `file:${path.resolve(packDir, file)}`];
  }));

function collect(directory) {
  for (const entry of fs.readdirSync(directory, { withFileTypes: true })) {
    const target = path.join(directory, entry.name);
    if (entry.isDirectory() && entry.name !== 'node_modules' && entry.name !== 'target') collect(target);
    if (entry.isFile() && entry.name === 'package.json') packageFiles.push(target);
  }
}

collect(runtimeRoot);
let replacements = 0;
for (const file of packageFiles) {
  const pkg = JSON.parse(fs.readFileSync(file, 'utf8'));
  pkg.pnpm = { ...pkg.pnpm, overrides: { ...pkg.pnpm?.overrides, ...localPacks } };
  for (const group of ['dependencies', 'devDependencies']) {
    for (const name of Object.keys(pkg[group] ?? {})) {
      if (!name.startsWith('@judo/')) continue;
      if (!localPacks[name]) throw new Error(`Missing local pack for ${name}`);
      pkg[group][name] = localPacks[name];
      replacements += 1;
    }
  }
  fs.writeFileSync(file, `${JSON.stringify(pkg, null, 2)}\n`);
}
if (!replacements) throw new Error(`No @judo dependencies found under ${runtimeRoot}`);
console.log(`Injected ${replacements} local @judo dependencies.`);
NODE
fi

echo "Building frontend-runtime actor for ${MODEL}..."
"${MVN[@]}" -f "${MODEL_DIR}/application/pom.xml" clean install "${SKIPS[@]}"

echo "Frontend-runtime build complete: ${MODEL_DIR}/application/frontend-runtime"
