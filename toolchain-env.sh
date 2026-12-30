# Maven and sdkman selection shared by regenerate-project.sh and the full-build-*.sh scripts (change mvnd-default, JNG-6469).
# Sourced, never run: it sets TOOLCHAIN_ROOT, MVN and MVN_IS_MVND, and works under "set -e" of the caller. Same selection
# as the judo.sh of the reference projects:
#
#   JUDO_MVN unset or empty   mvnd when it is on the PATH (the default); else the project's ./mvnw and one notice on stderr
#   JUDO_MVN=mvnw             the project's Maven wrapper ./mvnw (pinned Maven, no daemon); mvnw.cmd and the path of
#                             this project's ./mvnw are accepted as well
#   JUDO_MVN=mvnd             require mvnd (mvnd, mvnd.cmd or mvnd.exe, also with a path); exits when it cannot be executed
#   JUDO_SDKMAN=0             do not call sdkman (the JDK and mvnd come from the environment)
#
# Order in the caller: validate_judo_mvn (syntax only), setup_sdkman (may put mvnd on the PATH), resolve_maven.

TOOLCHAIN_ROOT="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

validate_judo_mvn () {
    [ -z "${JUDO_MVN:-}" ] && return 0
    local name="${JUDO_MVN##*[/\\]}"
    case "$name" in
        mvnd | mvnd.cmd | mvnd.exe)
            return 0
            ;;
        mvnw | mvnw.cmd)
            [ "$name" = "$JUDO_MVN" ] && return 0
            local dir="${JUDO_MVN%[/\\]*}"
            [ -z "$dir" ] && dir="/"
            case "$dir" in *\\*) dir=$(cygpath -u "$dir" 2>/dev/null || printf '%s' "$dir") ;; esac
            if [ -d "$dir" ] && [ "$(cd "$dir" && pwd -P)" = "$(cd "$TOOLCHAIN_ROOT" && pwd -P)" ]; then
                return 0
            fi
            ;;
    esac
    echo "JUDO_MVN must name mvnd (file name mvnd, mvnd.cmd or mvnd.exe, also with a path) or the Maven wrapper of this project (mvnw or mvnw.cmd, also with the project root as directory), got: $JUDO_MVN" >&2
    echo "Unset JUDO_MVN, or leave it empty, to build with mvnd (falling back to ./mvnw); JUDO_MVN=mvnw selects the wrapper." >&2
    exit 22
}

# sdkman applies .sdkmanrc (JDK, mvnd) of the working directory, which is the project root (callers cd there). "install" also installs the missing candidates. A failing
# sdkman never stops a "set -e" caller: it warns and the JDK and mvnd come from the environment.
setup_sdkman () {
    [ "${JUDO_SDKMAN:-}" = "0" ] && return 0
    local init="$HOME/.sdkman/bin/sdkman-init.sh"
    if [ ! -s "$init" ]; then
        echo "sdkman is not installed ($init), continuing with the JDK and mvnd of the environment (JUDO_SDKMAN=0 skips sdkman)." >&2
        return 0
    fi
    # shellcheck disable=SC1090
    source "$init" || echo "sdkman could not be initialised, continuing with the JDK and mvnd of the environment (JUDO_SDKMAN=0 skips sdkman)." >&2
    if type sdk > /dev/null 2>&1; then
        sdk env ${1:-} || echo "sdk env failed, continuing with the JDK and mvnd of the environment (JUDO_SDKMAN=0 skips sdkman)." >&2
    fi
    return 0
}

# Selects the Maven once (MVN, MVN_IS_MVND), after setup_sdkman. A notice goes to stderr when JUDO_MVN selects a tool or the
# default falls back to ./mvnw, none for the default mvnd.
resolve_maven () {
    MVN_IS_MVND=0
    local name="${JUDO_MVN:-}"
    name="${name##*[/\\]}"
    case "$name" in
        mvnw | mvnw.cmd)
            MVN="$TOOLCHAIN_ROOT/mvnw"
            echo "Maven wrapper selected through JUDO_MVN: ./mvnw (the project's pinned Maven, no daemon)" >&2
            ;;
        mvnd | mvnd.cmd | mvnd.exe)
            MVN="$JUDO_MVN"
            case "$MVN" in *\\*) MVN=$(cygpath -u "$MVN" 2>/dev/null || printf '%s' "$MVN") ;; esac
            local found=1
            case "$MVN" in
                */*) [ -x "$MVN" ] && found=0 ;;
                *)
                    if command -v "$MVN" > /dev/null 2>&1; then
                        found=0
                    elif [ "$MVN" = "mvnd" ]; then
                        case "${OSTYPE:-}" in msys* | cygwin*) command -v mvnd.cmd > /dev/null 2>&1 && MVN=mvnd.cmd && found=0 ;; esac
                    fi
                    ;;
            esac
            if [ $found -ne 0 ]; then
                echo "JUDO_MVN=$JUDO_MVN cannot be executed (no mvnd found). Install it (sdkman applies the project's .sdkmanrc) or build with JUDO_MVN=mvnw." >&2
                exit 22
            fi
            MVN_IS_MVND=1
            echo "Maven daemon selected through JUDO_MVN: $JUDO_MVN (it uses its own embedded Maven, not the project's mvnw)" >&2
            ;;
        *)
            local candidate=""
            if command -v mvnd > /dev/null 2>&1; then
                candidate=mvnd
            else
                case "${OSTYPE:-}" in msys* | cygwin*) command -v mvnd.cmd > /dev/null 2>&1 && candidate=mvnd.cmd ;; esac
            fi
            if [ -n "$candidate" ]; then
                MVN="$candidate"
                MVN_IS_MVND=1
            else
                MVN="$TOOLCHAIN_ROOT/mvnw"
                echo "mvnd is not available (sdkman off or install failed), using the project's ./mvnw instead; JUDO_MVN=mvnw selects it explicitly." >&2
            fi
            ;;
    esac
}
