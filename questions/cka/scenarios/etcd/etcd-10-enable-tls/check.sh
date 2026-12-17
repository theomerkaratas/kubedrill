source /questions/_shared/etcd.sh
tls="etcdctl --command-timeout=3s --endpoints=https://127.0.0.1:23790 --cacert=/course/etcd10/ca.crt"
with_cert() { [ "$(cp_run "$tls --cert=/course/etcd10/server.crt --key=/course/etcd10/server.key get /payments/provider --print-value-only")" = stripe ]; }
without_cert() { running && ! cp_run "$tls get /payments/provider"; }
http_off() { running && ! lab get /payments/provider; }
check "etcd-lab is running" running
check "With a client certificate, https://127.0.0.1:23790 serves the data" with_cert
check "Without a client certificate, requests are rejected" without_cert
check "Plain HTTP no longer works" http_off
