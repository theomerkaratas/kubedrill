source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" '[ "$(sort /course/kc01/contexts.txt)" = "$(printf "admin\nold\nstaging")" ]'; }
check "contexts.txt has all three names" t
