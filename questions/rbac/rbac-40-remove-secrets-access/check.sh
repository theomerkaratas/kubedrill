source /questions/_shared/exam.sh
run "No access to Secrets" '! kubectl auth can-i get secrets -n rbac-40 --as=dev-ali'
run "Still Pods" 'kubectl auth can-i list pods -n rbac-40 --as=dev-ali'
run "Still ConfigMaps" 'kubectl auth can-i list configmaps -n rbac-40 --as=dev-ali'
