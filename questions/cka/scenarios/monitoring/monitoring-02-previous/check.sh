source /questions/_shared/learn.sh
found() { on "$CONTROLPLANE" 'grep -q "FATAL disk quota exceeded" /course/mo02/crash.txt'; }
check "crash.txt has the message from before the crash" found
