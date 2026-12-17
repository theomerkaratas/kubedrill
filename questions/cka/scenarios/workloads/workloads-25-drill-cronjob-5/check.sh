source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drwos25 get cronjob monthly -o jsonpath='{.spec.schedule}')" = "0 0 1 * *" ]; }
check "The schedule is right" t1
