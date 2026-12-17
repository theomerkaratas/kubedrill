source /questions/_shared/exam.sh
run "mira.crt is signed by the cluster CA for mira" 'openssl verify -CAfile /etc/kubernetes/pki/ca.crt /course/hardtasks/28/mira.crt && openssl x509 -in /course/hardtasks/28/mira.crt -noout -subject | grep -q mira'
run "mira can list Pods" 'kubectl auth can-i list pods -n hardtasks-28 --as=mira'
