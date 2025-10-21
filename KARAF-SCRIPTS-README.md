# Karaf Distribution Scripts

This directory contains scripts to build and run the Karaf distribution locally, similar to how it's deployed in the CI/CD pipeline.

## Overview

- **build-karaf-dist.sh** - Builds a complete Karaf distribution locally
- **run-karaf.sh** - Runs Karaf in interactive console mode
- **run-karaf-server.sh** - Manages Karaf as a background server (daemon mode)
- **full-build-parallel.sh** - Original parallel build script (uses mvnd)

## Quick Start

### 1. Build the Karaf Distribution

```bash
./build-karaf-dist.sh
```

This script will:
- Calculate a version number (similar to CI/CD)
- Build all 8 test model applications:
  - ActionGroupTest
  - ApplicationSelectionTest
  - CardsAndLabelsTest
  - CRUDActionsTest
  - OperationParametersTest
  - SimpleOrderManagement
  - RelationTest
  - DebateTest
- Create the aggregated Karaf distribution in `karaf-offline/target/`

**Build time:** Approximately 15-30 minutes depending on your system.

### 2. Run Karaf

You have two options:

#### Option A: Interactive Console Mode

```bash
./run-karaf.sh
```

This starts Karaf in interactive mode where you can:
- Type `help` to see available commands
- Type `feature:list` to see installed features
- Type `bundle:list` to see installed bundles
- Type `logout` or press Ctrl+D to exit

#### Option B: Background Server Mode (Recommended)

```bash
# Start the server
./run-karaf-server.sh start

# Check status
./run-karaf-server.sh status

# View logs
./run-karaf-server.sh logs

# Connect to shell
./run-karaf-server.sh client

# Stop the server
./run-karaf-server.sh stop
```

## Script Details

### build-karaf-dist.sh

Builds a complete Karaf distribution that matches the CI/CD deployment.

**What it does:**
1. Stops any running mvnd daemon
2. Calculates a version number based on:
   - POM version
   - Current git branch
   - Commit hash
   - Timestamp
3. Builds each model application:
   - Generates source code
   - Compiles and installs to local Maven repository
4. Creates the final aggregated Karaf distribution

**Key differences from CI/CD:**
- Uses `install` instead of `deploy` (doesn't push to Nexus)
- No artifact signing
- Builds sequentially instead of parallel GitHub jobs

**Output:**
- Karaf distribution: `karaf-offline/target/apache-karaf-*.tar.gz`

### run-karaf.sh

Runs Karaf in interactive console mode.

**Features:**
- Auto-detects and extracts Karaf distribution
- Runs Karaf with full terminal interaction
- Useful for debugging and manual testing

**Usage:**
```bash
./run-karaf.sh
```

### run-karaf-server.sh

Manages Karaf as a background server process.

**Commands:**

| Command | Description |
|---------|-------------|
| `start` | Start Karaf server in background |
| `stop` | Stop Karaf server gracefully |
| `restart` | Restart the server |
| `status` | Check if Karaf is running |
| `logs` | Show and follow Karaf logs (tail -f) |
| `client` | Connect to Karaf shell |

**Examples:**

```bash
# Start server
./run-karaf-server.sh start

# Check if running
./run-karaf-server.sh status

# View real-time logs
./run-karaf-server.sh logs

# Connect to Karaf shell (while server is running)
./run-karaf-server.sh client

# Stop server
./run-karaf-server.sh stop
```

**PID file:** `.karaf.pid` (automatically managed)

### full-build-parallel.sh

Original build script using mvnd for parallel execution.

**Usage:**
```bash
./full-build-parallel.sh
```

This is faster but uses mvnd with parallel threads. Good for development builds.

## Deployment Comparison

### Local Build vs CI/CD

| Aspect | Local (build-karaf-dist.sh) | CI/CD (GitHub Actions) |
|--------|----------------------------|------------------------|
| Version | Timestamp-based | Branch-based |
| Artifact Publishing | Local only | Nexus repository |
| Signing | No | Yes (GPG) |
| Parallelization | Sequential models | Parallel GitHub jobs |
| Docker Image | Not created | Created and pushed |

### Running Karaf Like Production

The `run-karaf-server.sh start` command runs Karaf similar to the production deployment:
- Background daemon process
- Accessible via client shell
- Log files in `karaf-offline/target/extracted/apache-karaf-*/data/log/`

## Common Workflows

### Full Build and Run

```bash
# Build everything
./build-karaf-dist.sh

# Start server
./run-karaf-server.sh start

# Watch logs
./run-karaf-server.sh logs
```

### Development Cycle

```bash
# Quick build with mvnd
./full-build-parallel.sh

# Run interactively for testing
./run-karaf.sh
```

### Troubleshooting

```bash
# Check server status
./run-karaf-server.sh status

# View recent logs
./run-karaf-server.sh logs

# Connect to shell for debugging
./run-karaf-server.sh client

# Restart server
./run-karaf-server.sh restart
```

## Karaf Useful Commands

Once connected to Karaf (via `./run-karaf.sh` or `./run-karaf-server.sh client`):

```bash
# List all bundles
bundle:list

# List features
feature:list

# Install a feature
feature:install <feature-name>

# Check bundle status
bundle:info <bundle-id>

# View logs
log:display

# Tail logs
log:tail

# System information
system:info

# Shutdown
system:shutdown
```

## Environment Requirements

- JDK 21 (configured via SDKMAN)
- Maven/mvnd
- Git
- Bash shell

## Notes

- The Karaf distribution includes all test applications
- Each model has its own Karaf features
- The aggregated Karaf combines all models into a single runtime
- Default Karaf runs on port 8181 (HTTP) and 8101 (SSH)

## Troubleshooting

### "Karaf distribution not found"
Run `./build-karaf-dist.sh` first to build the distribution.

### "Port already in use"
Stop any running Karaf instances:
```bash
./run-karaf-server.sh stop
```

### Build failures
- Ensure JDK 21 is active: `java -version`
- Clean Maven cache: `mvnd clean`
- Stop mvnd: `mvnd --stop`

### Can't connect to Karaf client
- Check if server is running: `./run-karaf-server.sh status`
- Check logs: `./run-karaf-server.sh logs`

## See Also

- `.github/workflows/build.yml` - CI/CD build configuration
- `.github/workflows/deploy-to-tatami-tests.yml` - Deployment workflow
- `full-build-parallel.sh` - Fast parallel build script
