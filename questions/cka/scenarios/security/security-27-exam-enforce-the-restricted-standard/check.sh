source /questions/_shared/exam.sh
soon "A plain Pod is rejected" '! kubectl -n hx-psa run t --image=nginx:1.27-alpine --dry-run=server'
