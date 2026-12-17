source /questions/_shared/exam.sh
as='--as=system:serviceaccount:h-release:release-viewer'
run "The ServiceAccount exists" 'kubectl -n h-release get serviceaccount release-viewer'
run "ClusterRole h-release-viewer exists" 'kubectl get clusterrole h-release-viewer'
run "ClusterRoleBinding h-release-viewer-binding exists" 'kubectl get clusterrolebinding h-release-viewer-binding'
run "It can get Deployments in any Namespace" "kubectl auth can-i get deployments.apps -n kube-system $as"
run "It cannot delete them" "kubectl -n h-release get sa release-viewer >/dev/null && ! kubectl auth can-i delete deployments.apps -n kube-system $as"
