source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drwos21 get cronjob ping -o jsonpath='{.spec.schedule}')" = "*/5 * * * *" ]; }
check "The schedule is right" t1
