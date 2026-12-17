source /questions/_shared/constraint.sh
run "auditor can list Pods in compliance" 'kubectl auth can-i list pods -n compliance --as=system:serviceaccount:compliance:auditor'
run "auditor can read logs in compliance" 'kubectl auth can-i get pods --subresource=log -n compliance --as=system:serviceaccount:compliance:auditor'
run "auditor has no access in kube-system" '! kubectl auth can-i list pods -n kube-system --as=system:serviceaccount:compliance:auditor'
run "No Role was created" 'test -z "$(kubectl -n compliance get roles -o name)"'
frozen "ClusterRole log-inspector was not touched" t08 clusterrole/log-inspector default '{.metadata.uid} {.rules}'
