# Helpers for scenarios with a "do not modify this" rule. Source from setup.sh and check.sh.
# setup.sh takes a snapshot of the protected fields, check.sh compares against it.
source /questions/_shared/exam.sh

_snap() { kubectl -n "$2" get "$1" -o jsonpath="$3"; }

# freeze KEY resource namespace jsonpath
freeze() {
  local value
  value=$(_snap "$2" "$3" "$4")
  printf '%s' "$value" | put "/var/lib/kubedrill/frozen/$1"
}

_frozen() {
  local now
  now=$(_snap "$2" "$3" "$4" 2>/dev/null) && [ "$now" = "$(on "$CONTROLPLANE" "cat '/var/lib/kubedrill/frozen/$1'")" ]
}

# frozen "message" KEY resource namespace jsonpath     the fields are as they were after setup
frozen() {
  local m=$1; shift
  if _frozen "$@" </dev/null >/dev/null 2>&1; then
    pass "$m"
    echo "KIND: constraint"
  else
    fail "$m"
    echo "KIND: constraint"
    echo "WHY: this was changed, or deleted and created again, but the task says to leave it alone"
  fi
}

# What identifies an untouched object: the same object, with no change to its spec
SAME_SPEC='{.metadata.uid} {.metadata.generation}'
