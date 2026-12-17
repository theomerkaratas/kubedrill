source /questions/_shared/exam.sh
as='--as=system:serviceaccount:d-observe:watcher'
run "It can list Deployments in kube-system" "kubectl auth can-i list deployments.apps -n kube-system $as"
run "It can watch Deployments in default" "kubectl auth can-i watch deployments.apps -n default $as"
run "It cannot delete Deployments" "kubectl -n d-observe get sa watcher >/dev/null && ! kubectl auth can-i delete deployments.apps -n default $as"
run "It cannot read Secrets" "kubectl -n d-observe get sa watcher >/dev/null && ! kubectl auth can-i get secrets -n default $as"
eq "The Deployment runs as watcher" d-observe deploy/watcher '{.spec.template.spec.serviceAccountName}' watcher
up "The Deployment is running" d-observe deploy/watcher
