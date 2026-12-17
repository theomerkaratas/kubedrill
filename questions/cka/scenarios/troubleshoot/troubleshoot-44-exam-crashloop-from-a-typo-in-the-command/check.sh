source /questions/_shared/exam.sh
up "ticker is ready" tx-cron deployment/ticker
soon "It does not restart" '! kubectl -n tx-cron get pods -l app=ticker --no-headers | grep -Eq "CrashLoop|Error"'
