#!/usr/bin/env bash

set -euo pipefail

actors=(
  "ActionGroupTest/action_group_test__god__god:ActionGroupTest::God::God"
  "CRUDActionsTest/crudactions_test__actors__actor:CRUDActionsTest::actors::Actor"
  "OperationParametersTest/operation_parameters_test__actor:OperationParametersTest::Actor"
  "RelationTest/relation_test__actor:RelationTest::Actor"
  "DebateTest/debate_test__actor:DebateTest::Actor"
)

reference_root=
for entry in "${actors[@]}"; do
  path=${entry%%:*}
  actor=${entry#*:}
  model=${path%%/*}
  root="models/${model}/application/e2e/${path#*/}"

  grep -Fq 'PLAYWRIGHT_BASE_URL' "${root}/playwright/playwright.config.ts"
  grep -Fq '"@judo/test-ids": "0.33.0"' "${root}/playwright/package.json"
  grep -Fq '"type": "module"' "${root}/playwright/package.json"
  grep -Fq "modelName: '${model}'" "${root}/playwright/helpers/E2ETarget.ts"
  grep -Fq "actorName: '${actor}'" "${root}/playwright/helpers/E2ETarget.ts"
  grep -Fq "from '@judo/test-ids'" "${root}/playwright/helpers/TestIdHelper.ts"
  grep -Fq 'getButtonTestId' "${root}/playwright/helpers/TestIdHelper.ts"
  grep -Fq 'getFieldButtonTestId' "${root}/playwright/helpers/TestIdHelper.ts"
  grep -Fq 'getOptionTestId' "${root}/playwright/helpers/TestIdHelper.ts"
  grep -Fq 'getRowActionTestId' "${root}/playwright/helpers/TestIdHelper.ts"
  grep -Fq 'getTabTestId' "${root}/playwright/helpers/TestIdHelper.ts"
  grep -Fq 'getDialogTestId' "${root}/playwright/helpers/TestIdHelper.ts"
  grep -Fq 'testIds.row' "${root}/playwright/helpers/TableHelper.ts"
  grep -Fq 'testIds.cell' "${root}/playwright/helpers/TableHelper.ts"
  ! grep -Eq 'nth\(|div\[data-field' "${root}/playwright/helpers/TableHelper.ts"
  grep -Fq "E2E_TARGET.apiPath" "${root}/playwright/helpers/ApiHelper.ts"
  ! grep -Fq 'localhost:8181' "${root}/playwright/helpers/ApiHelper.ts"
  grep -Fq 'playwright/helpers/E2ETarget.ts' "${root}/.generator-ignore"
  grep -Fq 'playwright/helpers/TestIdHelper.ts' "${root}/.generator-ignore"

  if [[ -n "${reference_root}" ]]; then
    for file in .generator-ignore playwright/package.json playwright/playwright.config.ts \
      playwright/helpers/ApiHelper.ts playwright/helpers/TestIdHelper.ts \
      playwright/helpers/TableHelper.ts; do
      cmp -s "${reference_root}/${file}" "${root}/${file}"
    done
    cmp -s \
      <(sed -E "s/modelName: '[^']+'/modelName: '<model>'/; s/actorName: '[^']+'/actorName: '<actor>'/; s#apiPath: '[^']+'#apiPath: '<api>'#" "${reference_root}/playwright/helpers/E2ETarget.ts") \
      <(sed -E "s/modelName: '[^']+'/modelName: '<model>'/; s/actorName: '[^']+'/actorName: '<actor>'/; s#apiPath: '[^']+'#apiPath: '<api>'#" "${root}/playwright/helpers/E2ETarget.ts")
  else
    reference_root="${root}"
  fi
done

echo "Generated runtime E2E harness verified for ${#actors[@]} test actors."
