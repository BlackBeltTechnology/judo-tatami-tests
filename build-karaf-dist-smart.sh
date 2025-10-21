#!/bin/bash
set -e

# Script to build a complete Karaf distribution locally with smart parallelization
# - Code generation: parallel
# - pnpm install: serial (to avoid lock conflicts)
# - Build (including pnpm build): parallel

source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk env

# Calculate version similar to CI
calculate_version() {
    POM_VERSION=$(./mvnw org.apache.maven.plugins:maven-help-plugin:3.2.0:evaluate \
        -Dtycho.mode=maven \
        -DskipModelModules=true \
        -DskipApplicationModules=true \
        -DskipModulesGeneration \
        -DskipGeneratorCompile \
        -Dexpression=project.version \
        -q \
        -DforceStdout)

    if [[ "${POM_VERSION}" == *-SNAPSHOT ]]; then
        BASE_VERSION=$(echo "${POM_VERSION}" | cut -d'-' -f 1)
    else
        BASE_VERSION=${POM_VERSION}
    fi

    # Get current git branch
    BRANCH=$(git rev-parse --abbrev-ref HEAD)
    SHORT_COMMIT=$(git rev-parse --short HEAD)

    # Create local build version
    TAG_NAME=$(echo "${BRANCH}" | tr '#\/\.-' '_')
    VERSION_NUMBER="${BASE_VERSION}.$(date +%Y%m%d_%H%M%S)_${SHORT_COMMIT}_${TAG_NAME//[(\)]}"

    # Echo version info to stderr so it doesn't interfere with return value
    echo "Version from POM: ${POM_VERSION}" >&2
    echo "Base version: ${BASE_VERSION}" >&2
    echo "Building version: ${VERSION_NUMBER}" >&2

    # Return only the version number to stdout
    echo "${VERSION_NUMBER}"
}

# List of models to build (same as in GitHub Actions workflow)
MODELS=(
    "ActionGroupTest"
    "ApplicationSelectionTest"
    "CardsAndLabelsTest"
    "CRUDActionsTest"
    "OperationParametersTest"
    "SimpleOrderManagement"
    "RelationTest"
    "DebateTest"
)

echo "======================================"
echo "Starting Karaf Distribution Build"
echo "(Smart Parallelization)"
echo "======================================"
echo ""

# Calculate version
VERSION=$(calculate_version)
echo "Building with version: ${VERSION}"
echo ""

# Stop mvnd if running
echo "Stopping mvnd daemon..."
mvnd --stop || true
echo ""

# Build each model
for MODEL in "${MODELS[@]}"; do
    echo "======================================"
    echo "Building model: ${MODEL}"
    echo "======================================"

    echo "Step 1/3: Generating ${MODEL} project source codes (parallel)..."
    ./mvnw -Dstyle.color=always \
        -B \
        --no-transfer-progress \
        -e \
        -Drevision=${VERSION} \
        -T 4 \
        -DskipApplicationBuild \
        -DgenerateApplication \
        -DvalidateChecksum=false \
        compile \
        -f models/${MODEL}

    echo ""
    echo "Step 2/3: Installing ${MODEL} frontend dependencies (serial to avoid pnpm conflicts)..."
    ./mvnw -Dstyle.color=always \
        -B \
        --no-transfer-progress \
        -e \
        -Drevision=${VERSION} \
        -DskipKaraf \
        -DvalidateChecksum=false \
        -DskipDocker \
        -DskipSchemaCli \
        -DskipSchemaDocker \
        -Dfrontend.build.phase=install-only \
        process-resources \
        -f models/${MODEL}

    echo ""
    echo "Step 3/3: Building ${MODEL} application (parallel)..."
    ./mvnw -Dstyle.color=always \
        -B \
        --no-transfer-progress \
        -e \
        -Drevision=${VERSION} \
        -T 4 \
        -DskipKaraf \
        -DvalidateChecksum=false \
        -DskipDocker \
        -DskipSchemaCli \
        -DskipSchemaDocker \
        install \
        -f models/${MODEL}

    echo ""
    echo "✓ Completed ${MODEL}"
    echo ""
done

echo "======================================"
echo "Building Aggregated Karaf Distribution"
echo "======================================"
echo ""

# Build the final aggregated Karaf
./mvnw -Dstyle.color=always \
    -B \
    --no-transfer-progress \
    -e \
    -Drevision=${VERSION} \
    -Ddist=true \
    install

echo ""
echo "======================================"
echo "Build Complete!"
echo "======================================"
echo ""
echo "Version: ${VERSION}"
echo ""
echo "Karaf distribution should be available in:"
echo "  karaf-offline/target/"
echo ""
echo "To find the Karaf archive:"
echo "  find karaf-offline/target -name '*.tar.gz' -o -name '*.zip'"
echo ""
