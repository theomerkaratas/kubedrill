source /questions/_shared/exam.sh
run "Deployment staging-web exists" 'kubectl -n kx-team get deploy staging-web'
run "Service staging-web exists" 'kubectl -n kx-team get svc staging-web'
