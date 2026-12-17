source /questions/_shared/exam.sh
soon "Two endpoints" '[ "$(kubectl -n troubleshoot-47 get deploy api -o jsonpath="{.status.readyReplicas}")" = 2 ]'
