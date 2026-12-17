source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drwos24 get cronjob weekly -o jsonpath='{.spec.schedule}')" = "0 6 * * 1" ]; }
check "The schedule is right" t1
