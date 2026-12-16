source /questions/_shared/learn.sh
check "ConfigMap proxy has the file under key default.conf" [ "$(kubectl -n cf02 get configmap proxy -o jsonpath='{.data.default\.conf}')" = "server { listen 8080; }" ]
