source /questions/_shared/exam.sh
soon "6 replicas are rejected" '! kubectl -n admission-36 create deployment big --image=nginx:1.27-alpine --replicas=6 --dry-run=server'
run "2 replicas are fine" 'kubectl -n admission-36 create deployment ok --image=nginx:1.27-alpine --replicas=2 --dry-run=server'
