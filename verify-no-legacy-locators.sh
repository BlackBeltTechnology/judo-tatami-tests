#!/usr/bin/env bash
# Automated legacy-locator inventory for the Tatami Playwright corpus.
#
# Acceptance (react-template-e2e-parity, task 6.13): every checked-in spec and
# shared helper across the Playwright-enabled models must use the canonical
# engine-neutral selector contract. This script exits non-zero while any legacy
# locator pattern remains, and prints a per-file inventory.
#
# Usage: ./verify-no-legacy-locators.sh [model ...]
set -euo pipefail

cd "$(dirname "$0")"

MODELS=("$@")
if [ ${#MODELS[@]} -eq 0 ]; then
  # Discover every model that has a Playwright tree, so a new model cannot be skipped.
  while IFS= read -r model; do MODELS+=("$model"); done < <(
    find models -mindepth 5 -maxdepth 5 -type d -path 'models/*/application/e2e/*/playwright' |
      cut -d/ -f2 | sort -u)
fi

# Forbidden locator families. Each entry is "label|regex".
PATTERNS=(
  'icon-glyph accessible name|getByRole\((.|\n)*name:\s*.[^"'"'"']*\\u'
  'role locator|getByRole\('
  'label locator|getByLabel\('
  'text locator|getByText\('
  'placeholder locator|getByPlaceholder\('
  'nested generated _id|VisualElementIds?\.[A-Za-z0-9_.]*\._id'
  'raw model-path testid|data-testid=.[^"'"'"']*Actor/\(esm/'
  'positional fallback|\.(nth|first|last)\('
  'engine conditional|process\.env\.(PLAYWRIGHT_ENGINE|ENGINE)\b'
)

total=0
report=""

for model in "${MODELS[@]}"; do
  root="models/${model}/application/e2e"
  if ! compgen -G "${root}/*/playwright" >/dev/null; then
    echo "Unknown Playwright model: ${model}" >&2
    exit 2
  fi
  while IFS= read -r file; do
    file_hits=0
    file_report=""
    for entry in "${PATTERNS[@]}"; do
      label="${entry%%|*}"
      regex="${entry#*|}"
      count=$(grep -Ec "$regex" "$file" 2>/dev/null || true)
      count=${count:-0}
      if [ "$count" -gt 0 ]; then
        file_hits=$((file_hits + count))
        file_report+="      ${label}: ${count}"$'\n'
      fi
    done
    if [ "$file_hits" -gt 0 ]; then
      total=$((total + file_hits))
      report+="  ${file} (${file_hits})"$'\n'"${file_report}"
    fi
  # Generated, gitignored files (helpers/utils.ts, VisualElementIds.ts) are not
  # part of the checked-in corpus; scanning them would make the result depend
  # on whether the e2e module was built locally.
  done < <(find "$root"/*/playwright -name node_modules -prune -o -type f -name '*.ts' -print | git check-ignore -v -n --stdin | awk -F'\t' '$1 == "::" {print $2}' | sort)
done

if [ "$total" -eq 0 ]; then
  echo "Legacy locator inventory: clean (0 hits) across: ${MODELS[*]}"
  exit 0
fi

echo "Legacy locator inventory: ${total} hits remaining across: ${MODELS[*]}"
printf '%s' "$report"
exit 1
