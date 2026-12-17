source /questions/_shared/exam.sh
run "The ConfigMap holds the contents of the file" '[ "$(kubectl -n j-mailer get configmap mailer-settings -o jsonpath="{.data.mailer\.conf}")" = "$(cat /course/sim-j/15/mailer.conf)" ]'
