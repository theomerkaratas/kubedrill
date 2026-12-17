source /questions/_shared/exam.sh
run "nora can read logs" 'kubectl auth can-i get pods --subresource=log -n rbac-36 --as=nora'
run "nora cannot read Secrets" '! kubectl auth can-i get secrets -n rbac-36 --as=nora'
