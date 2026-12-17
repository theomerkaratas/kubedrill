source /questions/_shared/constraint.sh
run "CSR mira is approved" 'kubectl get csr mira -o jsonpath="{.status.conditions[*].type}" | grep -q Approved'
run "The certificate is for CN=mira and signed by the cluster CA" 'openssl x509 -in /course/hard/2/mira.crt -noout -subject | grep -Eq "CN ?= ?mira" && openssl verify -CAfile /etc/kubernetes/pki/ca.crt /course/hard/2/mira.crt'
run "The key belongs to the certificate" '[ "$(openssl x509 -in /course/hard/2/mira.crt -noout -pubkey)" = "$(openssl pkey -in /course/hard/2/mira.key -pubout)" ]'
run "mira can create Deployments in hard-csr" 'kubectl auth can-i create deployments.apps -n hard-csr --as=mira'
run "mira cannot create Deployments in default" '! kubectl auth can-i create deployments.apps -n default --as=mira'
run "mira cannot read Secrets" '! kubectl auth can-i get secrets -n hard-csr --as=mira'
