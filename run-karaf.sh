#!/bin/bash
set -e

# Script to run the Karaf distribution
# This script will find and execute the built Karaf instance

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KARAF_BASE_DIR="${SCRIPT_DIR}/karaf-offline/target"

# Color output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "======================================"
echo "Karaf Distribution Runner"
echo "======================================"
echo ""

# Function to find the Karaf distribution
find_karaf() {
    # Look for extracted Karaf directory
    KARAF_DIR=$(find "${KARAF_BASE_DIR}" -maxdepth 2 -type d -name "apache-karaf-*" 2>/dev/null | head -1)

    if [ -n "${KARAF_DIR}" ]; then
        echo "${KARAF_DIR}"
        return 0
    fi

    # Look for tar.gz archive
    KARAF_ARCHIVE=$(find "${KARAF_BASE_DIR}" -name "*.tar.gz" 2>/dev/null | head -1)

    if [ -n "${KARAF_ARCHIVE}" ]; then
        echo "${KARAF_ARCHIVE}"
        return 0
    fi

    # Look for zip archive
    KARAF_ARCHIVE=$(find "${KARAF_BASE_DIR}" -name "*.zip" 2>/dev/null | head -1)

    if [ -n "${KARAF_ARCHIVE}" ]; then
        echo "${KARAF_ARCHIVE}"
        return 0
    fi

    return 1
}

# Check if Karaf distribution exists
KARAF_PATH=$(find_karaf)

if [ -z "${KARAF_PATH}" ]; then
    echo -e "${RED}Error: Karaf distribution not found!${NC}"
    echo ""
    echo "Please build the Karaf distribution first using:"
    echo "  ./build-karaf-dist.sh"
    echo ""
    echo "Or for a quick build:"
    echo "  ./full-build-parallel.sh"
    echo ""
    exit 1
fi

echo -e "${GREEN}Found Karaf distribution:${NC} ${KARAF_PATH}"
echo ""

# Check if it's an archive and needs extraction
if [[ "${KARAF_PATH}" == *.tar.gz ]] || [[ "${KARAF_PATH}" == *.zip ]]; then
    echo "Extracting Karaf distribution..."

    EXTRACT_DIR="${KARAF_BASE_DIR}/extracted"
    mkdir -p "${EXTRACT_DIR}"

    if [[ "${KARAF_PATH}" == *.tar.gz ]]; then
        tar -xzf "${KARAF_PATH}" -C "${EXTRACT_DIR}"
    else
        unzip -q "${KARAF_PATH}" -d "${EXTRACT_DIR}"
    fi

    KARAF_DIR=$(find "${EXTRACT_DIR}" -maxdepth 1 -type d -name "apache-karaf-*" 2>/dev/null | head -1)

    if [ -z "${KARAF_DIR}" ]; then
        echo -e "${RED}Error: Failed to extract Karaf distribution${NC}"
        exit 1
    fi

    echo -e "${GREEN}Extracted to:${NC} ${KARAF_DIR}"
    echo ""
else
    KARAF_DIR="${KARAF_PATH}"
fi

# Verify Karaf bin directory exists
KARAF_BIN="${KARAF_DIR}/bin/karaf"

if [ ! -f "${KARAF_BIN}" ]; then
    echo -e "${RED}Error: Karaf executable not found at ${KARAF_BIN}${NC}"
    exit 1
fi

# Make sure the script is executable
chmod +x "${KARAF_BIN}"

echo "======================================"
echo "Starting Karaf..."
echo "======================================"
echo ""
echo "Karaf directory: ${KARAF_DIR}"
echo "Karaf executable: ${KARAF_BIN}"
echo ""
echo -e "${YELLOW}Tips:${NC}"
echo "  - Type 'help' in Karaf console to see available commands"
echo "  - Type 'feature:list' to see installed features"
echo "  - Type 'bundle:list' to see installed bundles"
echo "  - Type 'logout' or press Ctrl+D to exit"
echo "  - Press Ctrl+C to force stop"
echo ""
echo "======================================"
echo ""

# Run Karaf
"${KARAF_BIN}" "$@"
