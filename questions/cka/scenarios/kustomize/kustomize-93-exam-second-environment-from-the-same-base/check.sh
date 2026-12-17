source /questions/_shared/exam.sh
eq "2 replicas in kx-qa" kx-qa deployment/web '{.spec.replicas}' 2
run "qa/kustomization.yaml builds" 'kubectl kustomize /course/kustomize-93/qa'
