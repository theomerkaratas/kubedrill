source /questions/_shared/exam.sh
up "kz-web runs in kustomize-101" kustomize-101 deploy/kz-web
run "The kustomization sets it" 'kubectl kustomize /course/kustomize/101/app | grep -q "namespace: kustomize-101"'
