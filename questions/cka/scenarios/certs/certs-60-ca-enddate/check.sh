source /questions/_shared/exam.sh
run "The date is right" '[ "$(cat /course/certs/60/ca-expiry.txt)" = "$(openssl x509 -in /etc/kubernetes/pki/ca.crt -noout -enddate)" ]'
