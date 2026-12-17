source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "Warning" /course/mo15/warnings.txt'; }
check "warnings.txt contains the warning" t1
n() { on "$CONTROLPLANE" '! grep -q " Normal " /course/mo15/warnings.txt'; }
check "warnings.txt contains no Normal events" n
