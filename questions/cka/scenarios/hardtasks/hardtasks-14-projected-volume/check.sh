source /questions/_shared/constraint.sh
run "config.ini has the setting" '[ "$(kubectl -n hard-config exec reader -- cat /etc/app/config.ini)" = "mode=strict" ]'
run "password has the Secret value" '[ "$(kubectl -n hard-config exec reader -- cat /etc/app/password)" = "lab-only-value" ]'
run "There are exactly these two files" '[ "$(kubectl -n hard-config exec reader -- ls /etc/app | sort | tr "\n" " ")" = "config.ini password " ]'
run "It is one projected volume" 'kubectl -n hard-config get pod reader -o jsonpath="{.spec.volumes[*].projected.sources}" | grep -q app-credentials'
