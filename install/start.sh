#!/usr/bin/env bash
# Start KubeDrill on macOS or Linux. The only requirement is Docker.
#
#   ./start.sh            download and start the lab, wait until it is ready
#   ./start.sh stop       stop the lab, keep the cluster for next time
#   ./start.sh status     show what is running
#   ./start.sh logs       follow the logs
#   ./start.sh destroy    remove the lab including its cluster
#
# Use another port with:  LAB_PORT=9000 ./start.sh
set -euo pipefail

# Works from any directory: everything is relative to this script.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -z "${LAB_PORT:-}" ] && [ -f "$DIR/.env" ]; then
  LAB_PORT="$(sed -n 's/^LAB_PORT=//p' "$DIR/.env" | tail -n 1)"
fi
export LAB_PORT="${LAB_PORT:-8080}"
WAIT_SECONDS=900

say() { printf '==> %s\n' "$*"; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }
compose() { docker compose -f "$DIR/docker-compose.yml" "$@"; }

check_docker() {
  if ! command -v docker >/dev/null 2>&1; then
    case "$(uname -s)" in
      Darwin) die "Docker is not installed. Get Docker Desktop: https://docs.docker.com/desktop/setup/install/mac-install/" ;;
      *)      die "Docker is not installed. Install Docker Engine: https://docs.docker.com/engine/install/" ;;
    esac
  fi
  local out
  if ! out="$(docker info 2>&1)"; then
    case "$(uname -s):$out" in
      Darwin:*)                    die "Docker is not running. Start Docker Desktop and try again." ;;
      *[Pp]ermission\ denied*)     die "no permission to use Docker. Run this script with sudo, or add your user to the docker group:  sudo usermod -aG docker \$USER  (then log in again)" ;;
      *)                           die "Docker is not running. Start it with:  sudo systemctl start docker" ;;
    esac
  fi
  docker compose version >/dev/null 2>&1 ||
    die "Docker Compose v2 is missing: https://docs.docker.com/compose/install/"
}

# The database password is generated once and kept next to the compose file.
ensure_env() {
  grep -q '^POSTGRES_PASSWORD=' "$DIR/.env" 2>/dev/null && return 0
  local password
  password="$(od -An -N24 -tx1 /dev/urandom | tr -d ' \n')"
  (umask 077; printf '\nPOSTGRES_PASSWORD=%s\n' "$password" >> "$DIR/.env")
}

env_status() {
  # The env image has no Python: busybox wget asks the API, and sed picks the state and the detail
  # out of the start of the JSON ({"state":"...","detail":"...",...}). awk then decodes the detail's
  # JSON escapes in one pass, so that a literal backslash in it is never read as the start of another.
  local json
  json="$(compose exec -T env wget -qO- -T 5 http://localhost:8000/api/env/status 2>/dev/null)" || { echo "starting"; return; }
  # LC_ALL=C: awk then works on bytes, so that \uXXXX can be written out as UTF-8 byte by byte.
  printf '%s\n' "$json" | sed -En 's/^\{"state":"([^"]*)","detail":"(([^"\\]|\\.)*)".*/\1 \2/p' | LC_ALL=C awk '
    function hex(h,   i, n, d) { n = 0; for (i = 1; i <= 4; i++) { d = index("0123456789abcdef", tolower(substr(h, i, 1))); if (!d) return -1; n = n * 16 + d - 1 } return n }
    function utf8(cp) {
      if (cp < 128) return sprintf("%c", cp)
      if (cp < 2048) return sprintf("%c%c", 192 + int(cp / 64), 128 + cp % 64)
      if (cp < 65536) return sprintf("%c%c%c", 224 + int(cp / 4096), 128 + int(cp / 64) % 64, 128 + cp % 64)
      return sprintf("%c%c%c%c", 240 + int(cp / 262144), 128 + int(cp / 4096) % 64, 128 + int(cp / 64) % 64, 128 + cp % 64)
    }
    { i = index($0, " "); printf "%s ", substr($0, 1, i - 1); s = substr($0, i + 1); out = ""
      for (n = 1; n <= length(s); n++) {
        c = substr(s, n, 1)
        if (c != "\\") { out = out c; continue }
        c = substr(s, ++n, 1)
        if (c == "n") out = out "\n"; else if (c == "t") out = out "\t"; else if (c == "r") out = out "\r"
        else if (c == "b") out = out "\b"; else if (c == "f") out = out "\f"
        else if (c == "u" && (cp = hex(substr(s, n + 1, 4))) >= 0) {
          n += 4
          if (cp >= 55296 && cp < 56320 && substr(s, n + 1, 2) == "\\u" && (lo = hex(substr(s, n + 3, 4))) >= 56320 && lo < 57344) {
            cp = 65536 + (cp - 55296) * 1024 + (lo - 56320); n += 6   # a surrogate pair
          }
          out = out utf8(cp)
        } else out = out c   # \" \\ \/
      }
      print out }'
}

up() {
  ensure_env
  say "Downloading the images"
  compose pull || { sleep 3; compose pull; } || say "could not download the images, trying with the ones already on this machine"
  say "Starting the lab (the first run also downloads Kubernetes, about 1 GB)"
  compose up -d || die "could not start the containers. If port $LAB_PORT is taken, pick another one:  LAB_PORT=9000 $0"

  say "Waiting for the Kubernetes cluster"
  local waited=0 status last=""
  while :; do
    status="$(env_status)"
    case "$status" in
      # "stopped" is fine too: the cluster turns itself off when idle and starts with the next scenario.
      ready*|stopped*) break ;;
      error*) die "the cluster failed to start: ${status#error }
       See the logs with:  $0 logs" ;;
    esac
    if [ "$status" != "$last" ]; then
      echo "    ${status#starting }"
      last="$status"
    fi
    [ "$waited" -lt "$WAIT_SECONDS" ] || die "the cluster was not ready after $((WAIT_SECONDS / 60)) minutes. See the logs with:  $0 logs"
    sleep 5
    waited=$((waited + 5))
  done

  echo
  say "KubeDrill is ready:  http://localhost:$LAB_PORT/menu"
  echo "    stop it with:  $0 stop"
}

destroy() {
  local answer
  ensure_env
  read -r -p "This deletes the lab cluster, your accounts and everything in them. Continue? [y/N] " answer
  case "$answer" in
    y|Y|yes) compose down -v --rmi all ;;
    *) echo "Nothing was deleted." ;;
  esac
}

case "${1:-up}" in
  up)      check_docker; up ;;
  stop)    check_docker; ensure_env; compose stop ;;
  status)  check_docker; ensure_env; compose ps; echo "cluster: $(env_status)" ;;
  logs)    check_docker; ensure_env; compose logs -f --tail 100 ;;
  destroy) check_docker; destroy ;;
  -h|--help|help) sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//' ;;
  *) die "unknown command '$1'. Use: up, stop, status, logs, destroy" ;;
esac
