source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drcog25 get secret cache-login -o jsonpath='{.data.role}' | base64 -d)" = reader ]; }
check "role is reader" t1
