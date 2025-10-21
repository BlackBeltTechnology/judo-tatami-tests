#!/bin/bash
set -e

# Final optimized Karaf distribution build script
# Pre-installs Node.js once to a shared location to avoid parallel installation conflicts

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
echo "Karaf Distribution Build (Final)"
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

# Clean and pre-install Node.js to avoid parallel conflicts
echo "======================================"
echo "Setting up Node.js/pnpm"
echo "======================================"
echo ""

NODE_DIR=".nodejs"

# Remove any partial/corrupted installations
if [ -d "${NODE_DIR}" ]; then
    echo "Cleaning existing Node.js installation..."
    rm -rf "${NODE_DIR}"
fi

echo "Pre-installing Node.js and pnpm to shared directory..."
echo "This prevents parallel installation conflicts."
echo ""

# Install Node.js using the first model that has frontend
./mvnw -B \
    -q \
    -Drevision=${VERSION} \
    com.github.eirslett:frontend-maven-plugin:1.12.1:install-node-and-pnpm \
    -Dnode.version=v22.11.0 \
    -Dpnpm.version=v9.15.0 \
    -DinstallDirectory="${PWD}/${NODE_DIR}" \
    -f models/ActionGroupTest/application/frontend-react 2>&1 | grep -E "(Installing|Installed|Downloaded)" || true

if [ -f "${NODE_DIR}/node/node" ]; then
    echo "✓ Node.js $(${NODE_DIR}/node/node --version) installed successfully"
    echo "✓ pnpm installed to ${NODE_DIR}"
else
    echo "ERROR: Node.js installation failed!"
    exit 1
fi

echo ""

# Build each model
for MODEL in "${MODELS[@]}"; do
    echo "======================================"
    echo "Building model: ${MODEL}"
    echo "======================================"

    echo "Step 1/2: Generating ${MODEL} project source codes (parallel)..."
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
    echo "Step 2/2: Building and installing ${MODEL} (parallel - Node.js already installed)..."
    # Now safe to use -T 4 since Node.js is pre-installed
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
echo "Karaf distribution location:"
find karaf-offline/target -name "*.tar.gz" -o -name "*.zip" 2>/dev/null | head -1
echo ""
echo "To run Karaf:"
echo "  ./run-karaf-server.sh start"
echo "  ./run-karaf.sh"
echo ""
