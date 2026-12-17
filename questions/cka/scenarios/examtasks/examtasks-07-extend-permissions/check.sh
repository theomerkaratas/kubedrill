source /questions/_shared/constraint.sh
run "deployer can delete Pods in ci" 'kubectl auth can-i delete pods -n ci --as=system:serviceaccount:ci:deployer'
run "deployer cannot delete Deployments" '! kubectl auth can-i delete deployments.apps -n ci --as=system:serviceaccount:ci:deployer'
run "deployer cannot delete Pods in other Namespaces" '! kubectl auth can-i delete pods -n default --as=system:serviceaccount:ci:deployer'
frozen "Role pod-reader was not touched" t07r role/pod-reader ci '{.metadata.uid} {.rules}'
frozen "RoleBinding pod-reader was not touched" t07b rolebinding/pod-reader ci '{.metadata.uid} {.subjects} {.roleRef}'
