source /questions/_shared/exam.sh
run "The address is correct" '[ "$(tr -d "[:space:]" < /course/nodenet-30/nameserver)" = "$(kubectl -n kube-system get svc kube-dns -o jsonpath={.spec.clusterIP})" ]'
