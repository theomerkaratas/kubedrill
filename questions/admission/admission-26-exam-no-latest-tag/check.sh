source /questions/_shared/exam.sh
soon "latest is rejected" '! kubectl -n jx-tags create deploy t --image=nginx:latest --dry-run=server'
soon "A fixed tag is accepted" 'kubectl -n jx-tags create deploy t --image=nginx:1.27-alpine --dry-run=server'
