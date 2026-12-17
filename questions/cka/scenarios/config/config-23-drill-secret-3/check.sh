source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drcog23 get secret api-login -o jsonpath='{.data.client}' | base64 -d)" = mobile ]; }
check "client is mobile" t1
