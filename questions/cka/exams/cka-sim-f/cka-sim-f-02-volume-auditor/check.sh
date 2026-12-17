source /questions/_shared/exam.sh
as='--as=system:serviceaccount:f-audit:volume-auditor'
run "ClusterRole f-volume-auditor exists" 'kubectl get clusterrole f-volume-auditor'
run "ClusterRoleBinding f-volume-auditor-binding exists" 'kubectl get clusterrolebinding f-volume-auditor-binding'
run "It can list PersistentVolumes" "kubectl auth can-i list persistentvolumes $as"
run "It cannot delete PersistentVolumes" "kubectl -n f-audit get sa volume-auditor >/dev/null && ! kubectl auth can-i delete persistentvolumes $as"
eq "The Pod runs as volume-auditor" f-audit pod/volume-auditor '{.spec.serviceAccountName}' volume-auditor
eq "The Pod uses redis:7-alpine" f-audit pod/volume-auditor '{.spec.containers[0].image}' redis:7-alpine
