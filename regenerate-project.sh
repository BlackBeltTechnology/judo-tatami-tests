#!/usr/bin/env bash
set -e

# Runs from the repository root through the project's Maven wrapper (./mvnw). JUDO_MVN=mvnd opts into the Maven daemon
# (like judo.sh; any other value is rejected). JUDO_SDKMAN=0 skips sdkman (JDK from the environment).
cd "$(dirname "${BASH_SOURCE[0]}")"

MVN=./mvnw
MVN_IS_MVND=0
if [ -n "${JUDO_MVN:-}" ]; then
    case "${JUDO_MVN##*[/\\]}" in
        mvnd | mvnd.cmd | mvnd.exe) MVN="$JUDO_MVN"; MVN_IS_MVND=1 ;;
        *)
            echo "JUDO_MVN must name mvnd (file name mvnd, mvnd.cmd or mvnd.exe, also with a path), got: $JUDO_MVN" >&2
            exit 22
            ;;
    esac
fi

if [ "${JUDO_SDKMAN:-}" != "0" ]; then
    source "$HOME/.sdkman/bin/sdkman-init.sh"
    sdk env
fi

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
