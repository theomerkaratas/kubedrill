source /questions/_shared/exam.sh
soon "A new Pod gets the requests" 'kubectl -n jx-def run t --image=nginx:1.27-alpine --dry-run=server -o jsonpath="{.spec.containers[0].resources.requests}" | grep -q 75m'
