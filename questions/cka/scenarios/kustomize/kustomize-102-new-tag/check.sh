source /questions/_shared/exam.sh
eq "The cluster runs 1.27" kustomize-102 deploy/web '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
run "deploy.yaml is untouched" 'grep -q 1.25-alpine /course/kustomize/102/app/deploy.yaml'
