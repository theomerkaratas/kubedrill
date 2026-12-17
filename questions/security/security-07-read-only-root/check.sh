source /questions/_shared/learn.sh
w() { local out; out=$(kubectl -n se07 exec app -- touch /probe 2>&1) && return 1; echo "$out" | grep -qi "read-only"; }
check "Writing to / is refused" w
