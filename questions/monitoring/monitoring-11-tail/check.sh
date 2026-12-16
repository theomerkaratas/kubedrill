source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" '[ "$(cat /course/mo11/tail.txt)" = "$(printf "line 496\nline 497\nline 498\nline 499\nline 500")" ]'; }
check "tail.txt has exactly the last 5 lines" t
