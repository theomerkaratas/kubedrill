# Helpers for the Linux system administration scenarios (LFCS). Source from setup.sh and check.sh.
# The terminal of a scenario is a root shell on the control plane node, so these run there.
source /questions/_shared/exam.sh

# chk "description" <<'EOF' ... EOF
# PASS if the script on stdin succeeds on the node. Any failing command fails it (set -e).
# Don't end a pipe in `grep -q`: pipefail turns the SIGPIPE into a failure. Send grep to /dev/null instead.
chk() {
  local msg=$1
  if { echo 'set -eo pipefail'; cat; } | docker exec -i "$CONTROLPLANE" bash -s >/dev/null 2>&1; then pass "$msg"; else fail "$msg"; fi
}
