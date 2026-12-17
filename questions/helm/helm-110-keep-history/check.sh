source /questions/_shared/exam.sh
soon "The Deployment is gone" '! kubectl -n helm-110 get deploy trial-hello 2>/dev/null'
run "The history is still there" 'helm history trial -n helm-110 | grep -q uninstalled'
