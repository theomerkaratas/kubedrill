source /questions/_shared/exam.sh
run "The CN is right" 'openssl x509 -in /course/certs/51/tls.crt -noout -subject | grep -q intranet.kubedrill.local'
run "It is valid for about 30 days" 'openssl x509 -in /course/certs/51/tls.crt -noout -checkend $((28*86400)) && ! openssl x509 -in /course/certs/51/tls.crt -noout -checkend $((32*86400))'
