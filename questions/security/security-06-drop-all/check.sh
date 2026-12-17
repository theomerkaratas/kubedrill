source /questions/_shared/learn.sh
z() { kubectl -n se06 exec app -- grep -Eq '^CapEff:[[:space:]]+0+$' /proc/1/status; }
check "The process has no capabilities" z
