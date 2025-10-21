#!/bin/bash
set -e

# Optimized Karaf distribution build script
# Pre-installs Node.js/pnpm once to avoid parallel installation conflicts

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
echo "(Optimized with Pre-installed Node.js)"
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

# Pre-install Node.js and pnpm to shared directory
echo "======================================"
echo "Pre-installing Node.js and pnpm"
echo "======================================"
echo "This avoids parallel installation conflicts..."
echo ""

# Install Node.js to shared location by building one frontend module
FIRST_MODEL="${MODELS[0]}"
echo "Installing via ${FIRST_MODEL}..."
./mvnw -Dstyle.color=always \
    -B \
    --no-transfer-progress \
    -q \
    -Drevision=${VERSION} \
    com.github.eirslett:frontend-maven-plugin:1.12.1:install-node-and-pnpm \
    -f models/${FIRST_MODEL} \
    -pl :*-frontend-react-* \
    -am 2>/dev/null || true

echo "✓ Node.js and pnpm pre-installed to .nodejs/"
echo ""

# Build each model
for MODEL in "${MODELS[@]}"; do
    echo "======================================"
    echo "Building model: ${MODEL}"
    echo "======================================"

    echo "Step 1/2: Generating ${MODEL} project source codes..."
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
    echo "Step 2/2: Building and installing ${MODEL} application project (parallel)..."
    # Now we can use -T 4 safely since Node.js is pre-installed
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
