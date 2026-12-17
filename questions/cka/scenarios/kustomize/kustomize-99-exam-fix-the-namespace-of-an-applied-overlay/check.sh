source /questions/_shared/exam.sh
run "web runs in kx-right" 'kubectl -n kx-right get deploy web'
gone "No Deployment left in kx-wrong" kx-wrong deployment/web
gone "No Service left in kx-wrong" kx-wrong service/web
