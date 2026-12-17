source /questions/_shared/exam.sh
run "The certificate is for deniz" 'openssl x509 -noout -subject -in /course/certs-41/deniz.crt | grep -q deniz'
