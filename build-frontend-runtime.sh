#!/bin/bash
set -e

# Build script focused on generating and building frontend-runtime packages
# and their necessary dependency modules only.
#
# What this script does:
#   1. Generates project source codes (module structure from templates)
#   2. Builds frontend-runtime model transformations (ESM to UI) and
#      frontend-runtime actor packages (pnpm install + vite build)
#
# Uses mvn (not mvnd) for the build step to avoid ETL race conditions
# during parallel model transformations and Smart Builder module banning.
#
# What this script skips:
#   Backend models, schema, SDK, REST, Docker, Karaf, E2E, frontend-react

source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk env

MVND_OPTS=$(cat << EOF
-Dmvnd.threads=4
-V
-U
-Dhttp.keepAlive=false
-Dmaven.wagon.http.pool=false
-Dmaven.wagon.httpconnectionManager.ttlSeconds=120
--no-transfer-progress
--color always
--fail-fast
-e
EOF
)

MVN_OPTS=$(cat << EOF
-V
-U
-Dhttp.keepAlive=false
-Dmaven.wagon.http.pool=false
-Dmaven.wagon.httpconnectionManager.ttlSeconds=120
--no-transfer-progress
--color always
-fn
-e
EOF
)

SKIP_FLAGS=$(cat << EOF
-DskipSchema=true
-DskipSDK=true
-DskipKaraf=true
-DskipDocker=true
-DskipFrontendReact=true
-DskipE2E=true
-DskipSchemaCli=true
-DskipSchemaDocker=true
EOF
)

echo "Stop mvnd..."
mvnd --stop

echo "==========================================="
echo " Step 1: Clean project"
echo "==========================================="
mvnd $MVND_OPTS -Dmvnd.threads=4 clean -DvalidateChecksum=false -DskipApplicationBuild=true

echo "==========================================="
echo " Step 2: Generate project source codes"
echo "==========================================="
mvnd $MVND_OPTS -Dmvnd.threads=4 compile \
    -Dmodels=true \
    -DmodelModules=true \
    -DgenerateProject=true \
    -DskipModels \
    -DvalidateChecksum=false \
    -DskipApplicationBuild=true \
    -DgenerateApplication=true

echo "==========================================="
echo " Step 3: Clean model and application modules"
echo "==========================================="
mvnd $MVND_OPTS -Dmvnd.threads=4 clean \
    -Dmodels=true \
    -DmodelModules=true \
    -DvalidateChecksum=false \
    -DskipApplicationBuild=true

mvnd $MVND_OPTS -Dmvnd.threads=4 clean \
    -Dmodels=true \
    -DapplicationModules=true \
    -DvalidateChecksum=false \
    $SKIP_FLAGS

# echo "Cleaning frontend-runtime dist/ and node_modules/ directories..."
# find models/*/application/frontend-runtime -maxdepth 2 \( -name "dist" -o -name "node_modules" \) -type d -exec rm -rf {} + 2>/dev/null || true

echo "==========================================="
echo " Step 4: Build frontend-runtime (model + actors)"
echo "==========================================="
set +e
mvn $MVN_OPTS install \
    -Dmodels=true \
    -DapplicationModules=true \
    -DvalidateChecksum=false \
    -DskipBackendModels=true \
    $SKIP_FLAGS
BUILD_EXIT=$?
set -e

echo "==========================================="
if [ $BUILD_EXIT -eq 0 ]; then
    echo " Frontend-runtime build complete! (all modules succeeded)"
else
    echo " Frontend-runtime build finished with errors (exit code: $BUILD_EXIT)"
    echo " Some modules may have TypeScript compilation errors in generated code."
fi
echo "==========================================="

exit $BUILD_EXIT
