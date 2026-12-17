source /questions/_shared/exam.sh
run "The overlay builds" 'kubectl kustomize /course/kustomize-91/overlay'
run "Deployment web exists in kx-fix" 'kubectl -n kx-fix get deploy web'
