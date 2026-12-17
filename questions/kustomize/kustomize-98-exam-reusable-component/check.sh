source /questions/_shared/exam.sh
eq "ConfigMap debug exists" kx-comp configmap/debug '{.data.DEBUG}' true
run "It is defined as a Component" "grep -q 'kind: Component' /course/kustomize-98/components/debug/kustomization.yaml"
