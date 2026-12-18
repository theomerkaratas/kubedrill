#!/usr/bin/env bash
# Runs dockerd and the API server side by side; the container exits if either dies.
set -u
rm -f /run/dind/docker.sock /var/run/docker.pid

bash /lab/firewall.sh || { echo "Could not set the network rules; not starting." >&2; exit 1; }

dockerd-entrypoint.sh dockerd --host="$DOCKER_HOST" >/var/log/dockerd.log 2>&1 &
dockerd_pid=$!
python3 /lab/server.py &
server_pid=$!

trap 'kill $server_pid $dockerd_pid 2>/dev/null; wait; exit 0' TERM INT
wait -n
kill $server_pid $dockerd_pid 2>/dev/null
exit 1
