source /questions/_shared/exam.sh
like "The request is approved" default csr/e-maya '{.status.conditions[*].type}' Approved
run "The certificate is saved and is for maya" 'openssl x509 -in /course/sim-e/8/maya.crt -noout -subject | grep -q maya'
run "maya can create Deployments in e-apps" 'kubectl auth can-i create deployments.apps -n e-apps --as=maya'
run "maya cannot delete them" 'kubectl -n e-apps get role developer >/dev/null && ! kubectl auth can-i delete deployments.apps -n e-apps --as=maya'
run "maya cannot create them elsewhere" 'kubectl -n e-apps get role developer >/dev/null && ! kubectl auth can-i create deployments.apps -n default --as=maya'
