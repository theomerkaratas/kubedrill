source /questions/_shared/exam.sh
run "The date is correct" '[ "$(cat /course/certs-49/expiry)" = "$(kubectl -n tls-api get secret api-tls -o jsonpath="{.data.tls\.crt}" | base64 -d | openssl x509 -noout -enddate)" ]'
