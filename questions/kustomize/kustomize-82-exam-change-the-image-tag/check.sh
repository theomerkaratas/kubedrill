source /questions/_shared/exam.sh
eq "Image is httpd:2-alpine" kx-users deployment/web '{.spec.template.spec.containers[0].image}' httpd:2-alpine
run "The base is unchanged" "grep -q nginx:1.27-alpine /course/kustomize-82/base/deployment.yaml"
