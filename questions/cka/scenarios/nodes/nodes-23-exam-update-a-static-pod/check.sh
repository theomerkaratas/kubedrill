source /questions/_shared/exam.sh
run "The manifest has the new image" "grep -q 'image: httpd:2-alpine' /etc/kubernetes/manifests/nx-banner.yaml"
soon "The running Pod has the new image" '[ "$(kubectl get pod nx-banner-cka-control-plane -o jsonpath={.spec.containers[0].image})" = httpd:2-alpine ]'
