source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drcog22 get secret mail-login -o jsonpath='{.data.host}' | base64 -d)" = smtp.test ]; }
check "host is smtp.test" t1
