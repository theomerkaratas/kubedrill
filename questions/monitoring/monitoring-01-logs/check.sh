source /questions/_shared/learn.sh
found() { on "$CONTROLPLANE" '[ "$(cat /course/mo01/error.txt)" = "ERROR card gateway refused connection" ]'; }
check "error.txt contains exactly the error line" found
