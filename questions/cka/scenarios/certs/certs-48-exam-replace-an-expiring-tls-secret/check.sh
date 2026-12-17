source /questions/_shared/exam.sh
run "The Secret has the new certificate" '[ "$(kubectl -n tls-web get secret web-tls -o jsonpath="{.data.tls\.crt}" | base64 -d)" = "$(cat /course/certs-48/new.crt)" ]'
