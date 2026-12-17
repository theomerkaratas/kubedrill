source /questions/_shared/exam.sh
run "Signed by the CA" 'openssl verify -CAfile /course/certs-50/ca.crt /course/certs-50/registry.crt'
run "Valid for the name" 'openssl x509 -noout -ext subjectAltName -in /course/certs-50/registry.crt | grep -q DNS:registry.lab.internal'
run "The key belongs to it" '[ "$(openssl pkey -in /course/certs-50/registry.key -pubout)" = "$(openssl x509 -in /course/certs-50/registry.crt -noout -pubkey)" ]'
