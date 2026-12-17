source /questions/_shared/exam.sh
soon "6 replicas are rejected" '! kubectl -n jx-cap create deploy t --image=nginx --replicas=6 --dry-run=server'
soon "5 replicas are accepted" 'kubectl -n jx-cap create deploy t --image=nginx --replicas=5 --dry-run=server'
run "Other Namespaces are not affected" 'kubectl -n default create deploy jx-t --image=nginx --replicas=6 --dry-run=server'
