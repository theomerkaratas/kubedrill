source /questions/_shared/exam.sh
eq "Type is kubernetes.io/tls" cx-web secret/shop-tls '{.type}' kubernetes.io/tls
run "It contains the given certificate" '[ "$(kubectl -n cx-web get secret shop-tls -o jsonpath="{.data.tls\.crt}" | base64 -d)" = "$(cat /course/config-26/tls.crt)" ]'
