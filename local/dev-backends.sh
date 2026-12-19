#!/usr/bin/env bash
# Run the Cinemas Quarkus backends locally in `quarkus:dev`, on the ports that
# the local Apache (/opt/homebrew/etc/httpd/httpd.conf) proxies to:
#
#   dalogin  -> dalogin-quarkus                http 8181  /login
#   mbook    -> mbook-quarkus                  http 8888  /mbook-1  (+ WebSocket)
#   mbooks   -> mbooks-quarkus                 http 9000  /mbooks-1 (+ WebSocket)
#   simple   -> simple-service-webapp-quarkus  http 8085  /simple-service-webapp
#
# Foreground supervisor: Ctrl+C (or any child exiting) stops every process
# group this script started. It never touches pre-existing listeners.
# Bash 3.2 compatible (macOS /bin/bash). See local/README.md.

set -u

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/../.." && pwd -P) || exit 1

ALL_MODULES="dalogin mbook mbooks simple"

module_dir() {
  case "$1" in
    dalogin) echo "dalogin-quarkus" ;;
    mbook)   echo "mbook-quarkus" ;;
    mbooks)  echo "mbooks-quarkus" ;;
    simple)  echo "simple-service-webapp-quarkus" ;;
  esac
}
module_port() {
  case "$1" in
    dalogin) echo 8181 ;; mbook) echo 8888 ;; mbooks) echo 9000 ;; simple) echo 8085 ;;
  esac
}
module_debug_port() {
  case "$1" in
    dalogin) echo 5005 ;; mbook) echo 5006 ;; mbooks) echo 5007 ;; simple) echo 5008 ;;
  esac
}
normalize_module() {
  case "$1" in
    dalogin|login|dalogin-quarkus) echo dalogin ;;
    mbook|mbook-1|mbook-quarkus) echo mbook ;;
    mbooks|mbooks-1|mbooks-quarkus) echo mbooks ;;
    simple|simple-service-webapp|simple-service-webapp-quarkus) echo simple ;;
    *) return 1 ;;
  esac
}

usage() {
  cat <<EOF
Usage: $(basename "$0") [-h|--help] [all | MODULE...]

Runs selected Quarkus backends with './mvnw quarkus:dev' in the foreground.
Default (no MODULE or 'all'): dalogin mbook mbooks simple.

Modules (Apache path -> port, debug port):
  dalogin   /login                  -> 8181  (debug 5005)
  mbook     /mbook-1  (+WebSocket)  -> 8888  (debug 5006)
  mbooks    /mbooks-1 (+WebSocket)  -> 9000  (debug 5007)
  simple    /simple-service-webapp  -> 8085  (debug 5008)

Environment (all optional; existing values are respected):
  WILDFLY_URL             dalogin downstream base; default http://localhost (Apache :80)
  CINEMAS_DEBUG           'true' (default, unique ports above) or 'false' (no JDWP)
  CINEMAS_MAVEN_SETTINGS  Maven settings file passed as -s (e.g. k8infra/settings-local.xml)
  CINEMAS_MVN_ARGS        extra Maven args, whitespace-split (e.g. "-o")
  CINEMAS_LOG_DIR         log directory; default <repo>/.dev-logs
  CINEMAS_FOLLOW_LOGS     '1' (default) prefix-stream logs to the terminal, '0' to not
  CINEMAS_STOP_GRACE      seconds to wait after TERM before KILL; default 20

DB, Kafka (BOOTSTRAP_URL) and OTLP collectors are NOT started; start them yourself.
Press Ctrl+C to stop everything this script started.
EOF
}

log() { printf '[dev-backends] %s\n' "$*" >&2; }
die() { log "ERROR: $*"; exit 2; }

# ---- argument parsing -------------------------------------------------------
SELECTED=""
add_selected() {
  case " $SELECTED " in *" $1 "*) ;; *) SELECTED="${SELECTED:+$SELECTED }$1" ;; esac
}
for arg in "$@"; do
  case "$arg" in
    -h|--help) usage; exit 0 ;;
    all) for m in $ALL_MODULES; do add_selected "$m"; done ;;
    -*) usage >&2; die "unknown option: $arg" ;;
    *) m=$(normalize_module "$arg") || { usage >&2; die "unknown module: $arg"; }
       add_selected "$m" ;;
  esac
done
[ -n "$SELECTED" ] || SELECTED=$ALL_MODULES

DEBUG_MODE=${CINEMAS_DEBUG:-true}
case "$DEBUG_MODE" in true|false) ;; *) die "CINEMAS_DEBUG must be true or false" ;; esac
LOG_DIR=${CINEMAS_LOG_DIR:-$ROOT/.dev-logs}
FOLLOW=${CINEMAS_FOLLOW_LOGS:-1}
GRACE=${CINEMAS_STOP_GRACE:-20}
case "$GRACE" in ''|*[!0-9]*) die "CINEMAS_STOP_GRACE must be an integer" ;; esac

export WILDFLY_URL="${WILDFLY_URL:-http://localhost}"

MAVEN_SETTINGS_ARGS=""
if [ -n "${CINEMAS_MAVEN_SETTINGS:-}" ]; then
  case "$CINEMAS_MAVEN_SETTINGS" in /*) s=$CINEMAS_MAVEN_SETTINGS ;; *) s=$ROOT/$CINEMAS_MAVEN_SETTINGS ;; esac
  case "$s" in *[[:space:]]*) die "CINEMAS_MAVEN_SETTINGS path must not contain spaces" ;; esac
  [ -f "$s" ] || die "CINEMAS_MAVEN_SETTINGS not found: $s"
  MAVEN_SETTINGS_ARGS="-s $s"
fi

# ---- preflight (nothing is spawned until all checks pass) -------------------
port_listeners() {
  # Prints listener PIDs if the TCP port is in LISTEN state (read-only check).
  lsof -nP -iTCP:"$1" -sTCP:LISTEN -t 2>/dev/null
}
HAVE_LSOF=1
command -v lsof >/dev/null 2>&1 || { HAVE_LSOF=0; log "WARN: lsof not found; skipping port pre-check"; }

fail=0
for m in $SELECTED; do
  d="$ROOT/$(module_dir "$m")"
  [ -x "$d/mvnw" ] || { log "ERROR: $m: missing executable $d/mvnw"; fail=1; }
  ports=$(module_port "$m")
  [ "$DEBUG_MODE" = true ] && ports="$ports $(module_debug_port "$m")"
  if [ "$HAVE_LSOF" = 1 ]; then
    for p in $ports; do
      pids=$(port_listeners "$p")
      if [ -n "$pids" ]; then
        log "ERROR: $m: port $p already has a listener (pid $(echo $pids)); not starting anything"
        fail=1
      fi
    done
  fi
done
[ "$fail" = 0 ] || exit 1

mkdir -p "$LOG_DIR" || die "cannot create log dir $LOG_DIR"

# ---- supervision ------------------------------------------------------------
# set -m gives every background job its own process group (pgid == job pid),
# so Maven, its forked dev-mode JVM and the log followers can be signalled as
# a group without touching anything this script did not start.
set -m

CHILD_PIDS=""      # "module:pgid" for Maven jobs
FOLLOW_PIDS=""     # pgids of log-follower pipelines
CLEANED=0

group_alive() { kill -0 -- "-$1" 2>/dev/null; }

cleanup() {
  [ "$CLEANED" = 1 ] && return
  CLEANED=1
  trap '' INT TERM HUP
  local entry pid waited alive
  for entry in $CHILD_PIDS; do
    pid=${entry#*:}
    if group_alive "$pid"; then
      log "stopping ${entry%%:*} (pgid $pid)"
      kill -TERM -- "-$pid" 2>/dev/null
    fi
  done
  waited=0
  while :; do
    alive=0
    for entry in $CHILD_PIDS; do group_alive "${entry#*:}" && alive=1; done
    [ "$alive" = 0 ] && break
    if [ "$waited" -ge "$GRACE" ]; then
      for entry in $CHILD_PIDS; do
        pid=${entry#*:}
        if group_alive "$pid"; then
          log "force-killing ${entry%%:*} (pgid $pid)"
          kill -KILL -- "-$pid" 2>/dev/null
        fi
      done
      break
    fi
    sleep 1; waited=$((waited + 1))
  done
  for pid in $FOLLOW_PIDS; do kill -TERM -- "-$pid" 2>/dev/null; done
  for entry in $CHILD_PIDS; do wait "${entry#*:}" 2>/dev/null; done
  for pid in $FOLLOW_PIDS; do wait "$pid" 2>/dev/null; done
  [ -n "$CHILD_PIDS" ] && log "all owned processes stopped; logs in $LOG_DIR"
}
trap 'log "interrupted"; cleanup; exit 130' INT
trap 'cleanup; exit 143' TERM HUP
trap 'cleanup' EXIT

log "repo root: $ROOT"
log "WILDFLY_URL=$WILDFLY_URL  debug=$DEBUG_MODE  logs=$LOG_DIR"
[ -n "$MAVEN_SETTINGS_ARGS" ] && log "maven settings: ${MAVEN_SETTINGS_ARGS#-s }"

for m in $SELECTED; do
  d="$ROOT/$(module_dir "$m")"
  port=$(module_port "$m")
  if [ "$DEBUG_MODE" = true ]; then
    dbg="-Ddebug=$(module_debug_port "$m") -Dsuspend=false"
  else
    dbg="-Ddebug=false"
  fi
  logf="$LOG_DIR/$m.log"
  : > "$logf"
  # Word splitting of $MAVEN_SETTINGS_ARGS, $CINEMAS_MVN_ARGS and $dbg is intended.
  ( cd "$d" && exec ./mvnw -B $MAVEN_SETTINGS_ARGS ${CINEMAS_MVN_ARGS:-} quarkus:dev \
      -Dquarkus.http.port="$port" $dbg \
      -Dquarkus.console.enabled=false \
      -Dquarkus.test.continuous-testing=disabled ) </dev/null >"$logf" 2>&1 &
  pid=$!
  CHILD_PIDS="${CHILD_PIDS:+$CHILD_PIDS }$m:$pid"
  log "started $m (pgid $pid) http :$port ${dbg%% *} -> $logf"
  if [ "$FOLLOW" = 1 ]; then
    # Subshell so $! is the pipeline's process-group leader.
    ( tail -n +1 -f "$logf" 2>/dev/null </dev/null | awk -v p="[$m] " '{ print p $0; fflush() }' ) &
    FOLLOW_PIDS="${FOLLOW_PIDS:+$FOLLOW_PIDS }$!"
  fi
done

log "running; press Ctrl+C to stop"
while :; do
  for entry in $CHILD_PIDS; do
    pid=${entry#*:}
    if ! kill -0 "$pid" 2>/dev/null; then
      wait "$pid"; rc=$?
      m=${entry%%:*}
      log "ERROR: $m exited (status $rc); last log lines from $LOG_DIR/$m.log:"
      tail -n 20 "$LOG_DIR/$m.log" | sed "s/^/  [$m] /" >&2
      log "stopping remaining modules"
      cleanup
      exit 1
    fi
  done
  sleep 1
done
