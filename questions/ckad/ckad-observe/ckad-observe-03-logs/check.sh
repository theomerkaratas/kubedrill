source /questions/_shared/exam.sh
run "main.log has the logs of main" 'grep -q main-started /course/ckad/logs/main.log && grep -q "ERROR disk full" /course/ckad/logs/main.log'
run "main.log has nothing of helper" '! grep -q helper-ready /course/ckad/logs/main.log'
run "crash.log has the previous logs of crasher" 'grep -q "fatal: config file missing" /course/ckad/logs/crash.log'
