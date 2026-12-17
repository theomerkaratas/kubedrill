source /questions/_shared/exam.sh
eq "Pod runs as lister" examtasks-38 pod/probe '{.spec.serviceAccountName}' lister
run "lister can list ConfigMaps" 'kubectl auth can-i list configmaps -n examtasks-38 --as=system:serviceaccount:examtasks-38:lister'
run "lister cannot delete them" '! kubectl auth can-i delete configmaps -n examtasks-38 --as=system:serviceaccount:examtasks-38:lister'
