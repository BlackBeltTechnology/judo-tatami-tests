#!/bin/bash
set -e

# Script to run Karaf as a background server (daemon mode)
# Similar to how it runs in the deployed environment

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KARAF_BASE_DIR="${SCRIPT_DIR}/karaf-offline/target"
PID_FILE="${SCRIPT_DIR}/.karaf.pid"

# Color output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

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

# Function to check if Karaf is running
is_karaf_running() {
    if [ -f "${PID_FILE}" ]; then
        PID=$(cat "${PID_FILE}")
        if ps -p "${PID}" > /dev/null 2>&1; then
            return 0
        fi
    fi
    return 1
}

# Function to start Karaf
start_karaf() {
    echo "======================================"
    echo "Starting Karaf Server"
    echo "======================================"
    echo ""

    if is_karaf_running; then
        echo -e "${YELLOW}Karaf is already running (PID: $(cat ${PID_FILE}))${NC}"
        echo "Use './run-karaf-server.sh stop' to stop it first"
        exit 1
    fi

    # Check if Karaf distribution exists
    KARAF_PATH=$(find_karaf)

    if [ -z "${KARAF_PATH}" ]; then
        echo -e "${RED}Error: Karaf distribution not found!${NC}"
        echo ""
        echo "Please build the Karaf distribution first using:"
        echo "  ./build-karaf-dist.sh"
        echo ""
        exit 1
    fi

    echo -e "${GREEN}Found Karaf distribution:${NC} ${KARAF_PATH}"
    echo ""

    # Check if it's an archive and needs extraction
    if [[ "${KARAF_PATH}" == *.tar.gz ]] || [[ "${KARAF_PATH}" == *.zip ]]; then
        echo "Extracting Karaf distribution..."

        EXTRACT_DIR="${KARAF_BASE_DIR}/extracted"
        rm -rf "${EXTRACT_DIR}"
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
    KARAF_START="${KARAF_DIR}/bin/start"

    if [ ! -f "${KARAF_START}" ]; then
        echo -e "${RED}Error: Karaf start script not found at ${KARAF_START}${NC}"
        exit 1
    fi

    # Make sure the script is executable
    chmod +x "${KARAF_START}"
    chmod +x "${KARAF_DIR}/bin/stop"
    chmod +x "${KARAF_DIR}/bin/status"

    echo "Starting Karaf in background mode..."

    # Start Karaf
    "${KARAF_START}"

    # Wait a moment for it to start
    sleep 2

    # Get the PID
    if [ -f "${KARAF_DIR}/instances/instance.properties" ]; then
        KARAF_PID=$(cat "${KARAF_DIR}/instances/instance.properties" | grep "item.0.pid" | cut -d'=' -f2)
    fi

    # Try alternative way to get PID
    if [ -z "${KARAF_PID}" ]; then
        KARAF_PID=$(pgrep -f "karaf.*${KARAF_DIR}" | head -1)
    fi

    if [ -n "${KARAF_PID}" ]; then
        echo "${KARAF_PID}" > "${PID_FILE}"
        echo -e "${GREEN}✓ Karaf started successfully${NC}"
        echo ""
        echo "PID: ${KARAF_PID}"
        echo "Karaf directory: ${KARAF_DIR}"
        echo ""
        echo -e "${BLUE}Useful commands:${NC}"
        echo "  ./run-karaf-server.sh status  - Check server status"
        echo "  ./run-karaf-server.sh stop    - Stop the server"
        echo "  ./run-karaf-server.sh logs    - View logs"
        echo "  ./run-karaf-server.sh client  - Connect to Karaf shell"
        echo ""
        echo "Log file: ${KARAF_DIR}/data/log/karaf.log"
    else
        echo -e "${RED}Failed to get Karaf PID. Check if it started correctly.${NC}"
        exit 1
    fi
}

# Function to stop Karaf
stop_karaf() {
    echo "======================================"
    echo "Stopping Karaf Server"
    echo "======================================"
    echo ""

    if ! is_karaf_running; then
        echo -e "${YELLOW}Karaf is not running${NC}"
        rm -f "${PID_FILE}"
        exit 0
    fi

    PID=$(cat "${PID_FILE}")

    # Try to find Karaf stop script
    KARAF_DIR=$(find "${KARAF_BASE_DIR}" -maxdepth 2 -type d -name "apache-karaf-*" 2>/dev/null | head -1)

    if [ -n "${KARAF_DIR}" ] && [ -f "${KARAF_DIR}/bin/stop" ]; then
        echo "Stopping Karaf gracefully..."
        "${KARAF_DIR}/bin/stop"
    else
        echo "Stopping Karaf (PID: ${PID})..."
        kill "${PID}"
    fi

    # Wait for process to stop
    for i in {1..10}; do
        if ! ps -p "${PID}" > /dev/null 2>&1; then
            echo -e "${GREEN}✓ Karaf stopped successfully${NC}"
            rm -f "${PID_FILE}"
            exit 0
        fi
        sleep 1
    done

    # Force kill if still running
    if ps -p "${PID}" > /dev/null 2>&1; then
        echo "Force stopping Karaf..."
        kill -9 "${PID}"
        sleep 1
    fi

    rm -f "${PID_FILE}"
    echo -e "${GREEN}✓ Karaf stopped${NC}"
}

# Function to check status
status_karaf() {
    echo "======================================"
    echo "Karaf Server Status"
    echo "======================================"
    echo ""

    if is_karaf_running; then
        PID=$(cat "${PID_FILE}")
        echo -e "${GREEN}✓ Karaf is running${NC}"
        echo "PID: ${PID}"

        KARAF_DIR=$(find "${KARAF_BASE_DIR}" -maxdepth 2 -type d -name "apache-karaf-*" 2>/dev/null | head -1)
        if [ -n "${KARAF_DIR}" ]; then
            echo "Directory: ${KARAF_DIR}"
            if [ -f "${KARAF_DIR}/data/log/karaf.log" ]; then
                echo "Log file: ${KARAF_DIR}/data/log/karaf.log"
            fi
        fi
    else
        echo -e "${RED}✗ Karaf is not running${NC}"
        rm -f "${PID_FILE}"
    fi
}

# Function to show logs
show_logs() {
    KARAF_DIR=$(find "${KARAF_BASE_DIR}" -maxdepth 2 -type d -name "apache-karaf-*" 2>/dev/null | head -1)

    if [ -z "${KARAF_DIR}" ]; then
        echo -e "${RED}Error: Karaf directory not found${NC}"
        exit 1
    fi

    LOG_FILE="${KARAF_DIR}/data/log/karaf.log"

    if [ ! -f "${LOG_FILE}" ]; then
        echo -e "${RED}Error: Log file not found: ${LOG_FILE}${NC}"
        exit 1
    fi

    echo "======================================"
    echo "Karaf Logs (tail -f)"
    echo "======================================"
    echo "Press Ctrl+C to stop following logs"
    echo ""

    tail -f "${LOG_FILE}"
}

# Function to connect to Karaf client
connect_client() {
    KARAF_DIR=$(find "${KARAF_BASE_DIR}" -maxdepth 2 -type d -name "apache-karaf-*" 2>/dev/null | head -1)

    if [ -z "${KARAF_DIR}" ]; then
        echo -e "${RED}Error: Karaf directory not found${NC}"
        exit 1
    fi

    CLIENT_BIN="${KARAF_DIR}/bin/client"

    if [ ! -f "${CLIENT_BIN}" ]; then
        echo -e "${RED}Error: Karaf client not found at ${CLIENT_BIN}${NC}"
        exit 1
    fi

    chmod +x "${CLIENT_BIN}"

    echo "Connecting to Karaf shell..."
    "${CLIENT_BIN}"
}

# Main script
case "${1:-}" in
    start)
        start_karaf
        ;;
    stop)
        stop_karaf
        ;;
    restart)
        stop_karaf
        sleep 2
        start_karaf
        ;;
    status)
        status_karaf
        ;;
    logs)
        show_logs
        ;;
    client|shell)
        connect_client
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status|logs|client}"
        echo ""
        echo "Commands:"
        echo "  start   - Start Karaf server in background"
        echo "  stop    - Stop Karaf server"
        echo "  restart - Restart Karaf server"
        echo "  status  - Check if Karaf is running"
        echo "  logs    - Show and follow Karaf logs"
        echo "  client  - Connect to Karaf shell"
        exit 1
        ;;
esac
