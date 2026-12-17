source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drwos23 get cronjob nightly -o jsonpath='{.spec.schedule}')" = "30 2 * * *" ]; }
check "The schedule is right" t1
