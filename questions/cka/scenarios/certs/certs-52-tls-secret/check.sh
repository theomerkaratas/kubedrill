source /questions/_shared/exam.sh
eq "Type" certs-52 secret/portal-tls '{.type}' kubernetes.io/tls
run "It holds that certificate" '[ "$(kubectl -n certs-52 get secret portal-tls -o jsonpath="{.data.tls\.crt}" | base64 -d)" = "$(cat /course/certs/52/cert.pem)" ]'
