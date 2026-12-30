#!/usr/bin/env bash
set -e

# Runs from the repository root. Maven is mvnd by default (JUDO_MVN=mvnw selects ./mvnw, mvnd missing falls back to ./mvnw
# with a notice); JUDO_SDKMAN=0 skips sdkman (JDK from the environment). See toolchain-env.sh.
cd "$(dirname "${BASH_SOURCE[0]}")"
source ./toolchain-env.sh
validate_judo_mvn
setup_sdkman
resolve_maven

MVN_OPTS=(
    -V
    -Dhttp.keepAlive=false
    -Dmaven.wagon.http.pool=false
    -Dmaven.wagon.httpconnectionManager.ttlSeconds=120
    --no-transfer-progress
    --color always
    --fail-fast
    -e
)
if [ $MVN_IS_MVND -eq 1 ]; then
    MVN_OPTS+=(-Dmvnd.threads=4)
    echo "Stop mvnd..."
    "$MVN" --stop
fi

# Tests skipped here: they assert the committed reference roots, which this very script regenerates.
echo "Build tests project generator..."
"$MVN" "${MVN_OPTS[@]}" -DgeneratorCompile=true -DskipTests clean install

echo "Regenerate test model configurations..."
"$MVN" "${MVN_OPTS[@]}" -DmodulesGeneration=true install

cp -rf ./target/tatami-tests-project/* ./
cp -rf ./target/tatami-tests-project/.github/* ./.github/

# The static checks (TP-16, TP-69) gate the regenerate flow: the copied reference roots must satisfy the toolchain contract.
echo "Check the regenerated reference roots (static toolchain checks)..."
"$MVN" "${MVN_OPTS[@]}" -DgeneratorCompile=true -pl generator-template test
