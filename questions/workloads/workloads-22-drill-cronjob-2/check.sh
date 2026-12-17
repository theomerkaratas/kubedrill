source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drwos22 get cronjob hourly -o jsonpath='{.spec.schedule}')" = "0 * * * *" ]; }
check "The schedule is right" t1
