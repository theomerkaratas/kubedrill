source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drcog21 get secret db-login -o jsonpath='{.data.user}' | base64 -d)" = reporter ]; }
check "user is reporter" t1
