source /questions/_shared/constraint.sh
run "inventory can list ConfigMaps" 'kubectl auth can-i list configmaps -n hard-api --as=system:serviceaccount:hard-api:inventory'
run "inventory cannot list Secrets" '! kubectl auth can-i list secrets -n hard-api --as=system:serviceaccount:hard-api:inventory'
run "inventory cannot delete ConfigMaps" '! kubectl auth can-i delete configmaps -n hard-api --as=system:serviceaccount:hard-api:inventory'
eq "probe uses the ServiceAccount" hard-api pod/probe '{.spec.serviceAccountName}' inventory
run "The saved response is the ConfigMap list" 'jq -e ".kind == \"ConfigMapList\"" /course/hard/25/configmaps.json && grep -q warehouse-north /course/hard/25/configmaps.json'
