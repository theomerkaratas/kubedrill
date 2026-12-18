source /questions/_shared/exam.sh
eq "Role pod-manager is bound to deployer" ckad-rbac-role rolebinding/deployer-binding '{.roleRef.name}{.subjects[0].name}' 'pod-managerdeployer'
run "deployer can create Pods" '[ "$(kubectl auth can-i create pods -n ckad-rbac-role --as=system:serviceaccount:ckad-rbac-role:deployer)" = yes ]'
run "deployer can delete Pods" '[ "$(kubectl auth can-i delete pods -n ckad-rbac-role --as=system:serviceaccount:ckad-rbac-role:deployer)" = yes ]'
run "deployer can list Pods" '[ "$(kubectl auth can-i list pods -n ckad-rbac-role --as=system:serviceaccount:ckad-rbac-role:deployer)" = yes ]'
run "deployer cannot update Pods" '[ "$(kubectl auth can-i update pods -n ckad-rbac-role --as=system:serviceaccount:ckad-rbac-role:deployer)" = no ]'
run "deployer cannot delete Deployments" '[ "$(kubectl auth can-i delete deployments -n ckad-rbac-role --as=system:serviceaccount:ckad-rbac-role:deployer)" = no ]'
run "deployer has no rights in other Namespaces" '[ "$(kubectl auth can-i list pods -n default --as=system:serviceaccount:ckad-rbac-role:deployer)" = no ]'
