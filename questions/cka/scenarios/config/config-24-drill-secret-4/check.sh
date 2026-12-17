source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drcog24 get secret git-login -o jsonpath='{.data.account}' | base64 -d)" = deployer ]; }
check "account is deployer" t1
