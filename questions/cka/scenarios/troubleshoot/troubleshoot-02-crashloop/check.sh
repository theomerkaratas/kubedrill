source /questions/_shared/troubleshoot.sh
fixed() { kubectl -n ts-mail get deployment mailer -o jsonpath='{.spec.template.spec.containers[0].command}' | grep -q 'sleep 1d'; }
check "The command runs sleep 1d" fixed
check "Deployment mailer is running" rolled_out ts-mail mailer
