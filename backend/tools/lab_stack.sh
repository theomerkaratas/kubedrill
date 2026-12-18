#!/usr/bin/env bash
# A throwaway lab for tests: builds the five images from this checkout, starts
# docker-compose.yml with them in its own compose project, and waits for env to be ready.
# Sourced by release_smoke.sh and nightly_scenarios.sh, from the repository root.
#
#   SMOKE_PROJECT    compose project name (default kubedrill-smoke-<pid>). Never use a name a
#                    real stack runs under: the project is removed at the end.
#   SMOKE_PORT       host port for the frontend (default 18089)
#   SMOKE_NODE_TAR   file to keep the kind node image in between runs (CI caches it)
#   SMOKE_KEEP=1     leave the project running, for a look around

PROJECT="${SMOKE_PROJECT:-kubedrill-smoke-$$}"
PORT="${SMOKE_PORT:-18089}"
NODE_TAR="${SMOKE_NODE_TAR:-}"
TAG=smoke
OWNER=theomerkaratas
READY_TIMEOUT=900

NODE_IMAGE=$(python3 -c 'import json;print(json.load(open("questions/manifest.json"))["requires"]["nodeImages"][0])')
IMAGES="frontend env checker auth questions"

export LAB_VERSION=$TAG LAB_CONTENT=$TAG LAB_PORT=$PORT
POSTGRES_PASSWORD=$(python3 -c 'import secrets;print(secrets.token_hex(8))')
export POSTGRES_PASSWORD

dc() { docker compose -p "$PROJECT" -f docker-compose.yml "$@"; }
say() { printf '\n==> %s\n' "$*"; }
fail() { printf '\nFAILED: %s\n' "$*" >&2; exit 1; }

cleanup() {
  status=$?
  if [ "$status" -ne 0 ] && [ "${STACK_LOGS:-1}" = 1 ]; then
    echo "---- compose ps"; dc ps -a 2>&1 || true
    echo "---- env logs";  dc logs --no-color --tail 120 env 2>&1 || true
    echo "---- checker logs"; dc logs --no-color --tail 40 checker 2>&1 || true
  fi
  if [ "${SMOKE_KEEP:-}" = 1 ]; then
    echo "left running: docker compose -p $PROJECT down -v"
  else
    say "Removing the throwaway project"
    dc down -v --remove-orphans -t 5 >/dev/null 2>&1 || true
    docker rm -f "$PROJECT-seed" >/dev/null 2>&1 || true
    docker volume rm "${PROJECT}_dind-data" >/dev/null 2>&1 || true
    for name in $IMAGES; do docker rmi "ghcr.io/$OWNER/kubedrill-$name:$TAG" >/dev/null 2>&1 || true; done
  fi
}
trap cleanup EXIT

# From inside the lab: the frontend is the one service on both networks, so it reaches
# env:8000 and checker:8000 by name, the way nginx does.
call() { dc exec -T frontend wget -q -O - -T 900 --post-data='' "$1"; }
get()  { dc exec -T frontend wget -q -O - -T 20 "$1"; }
json() { python3 -c "import json,sys; d=json.load(sys.stdin); print($1)"; }

stack_start() {
  say "Building the images"
  build() { docker build -q -f "$2" -t "ghcr.io/$OWNER/kubedrill-$1:$TAG" . >/dev/null; }
  build frontend frontend/Dockerfile
  build env backend/env/Dockerfile
  build checker backend/checker/Dockerfile
  build auth backend/auth/Dockerfile
  build questions backend/questions/Dockerfile

  say "Creating the project and giving its Docker the kind node image ($NODE_IMAGE)"
  # What isn't built here (the database) is pulled; the lab's own images are never pulled.
  dc config --images | grep -v "/kubedrill-" | xargs -n1 docker pull -q >/dev/null
  dc create --pull never >/dev/null
  if [ -n "$NODE_TAR" ] && [ -s "$NODE_TAR" ]; then
    echo "using $NODE_TAR"
  else
    docker pull -q "$NODE_IMAGE" >/dev/null
    if [ -n "$NODE_TAR" ]; then mkdir -p "$(dirname "$NODE_TAR")"; docker save -o "$NODE_TAR" "$NODE_IMAGE"; fi
  fi
  # The nested Docker keeps its images in the dind-data volume: load the image there before env
  # starts, as the first start would otherwise download it (about 1 GB).
  docker run -d --name "$PROJECT-seed" --privileged -e DOCKER_TLS_CERTDIR= -e DOCKER_HOST=unix:///var/run/docker.sock \
    -v "${PROJECT}_dind-data:/var/lib/docker" --entrypoint dockerd-entrypoint.sh \
    "ghcr.io/$OWNER/kubedrill-env:$TAG" dockerd --host=unix:///var/run/docker.sock >/dev/null
  for _ in $(seq 60); do
    docker exec -e DOCKER_HOST=unix:///var/run/docker.sock "$PROJECT-seed" docker info >/dev/null 2>&1 && break
    sleep 1
  done
  if [ -n "$NODE_TAR" ] && [ -s "$NODE_TAR" ]; then
    docker exec -i -e DOCKER_HOST=unix:///var/run/docker.sock "$PROJECT-seed" docker load < "$NODE_TAR" >/dev/null
  else
    docker save "$NODE_IMAGE" | docker exec -i -e DOCKER_HOST=unix:///var/run/docker.sock "$PROJECT-seed" docker load >/dev/null
  fi
  docker stop -t 20 "$PROJECT-seed" >/dev/null
  docker rm "$PROJECT-seed" >/dev/null

  say "Starting the lab"
  dc up -d --pull never >/dev/null

  say "Waiting for env to report ready (up to ${READY_TIMEOUT}s)"
  deadline=$((SECONDS + READY_TIMEOUT))
  last=""
  while :; do
    status=$(get http://env:8000/api/env/status 2>/dev/null || true)
    state=$(printf %s "$status" | json 'd["state"]' 2>/dev/null || echo unreachable)
    [ "$state" = "$last" ] || { echo "env: $state"; last=$state; }
    [ "$state" = ready ] && break
    [ "$state" = error ] && fail "env reported an error: $(printf %s "$status" | json 'd["detail"]')"
    [ $SECONDS -lt $deadline ] || fail "env was not ready after ${READY_TIMEOUT}s (last state: $state)"
    sleep 5
  done

}
