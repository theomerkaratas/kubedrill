source /questions/_shared/exam.sh
run "manifest.yaml is the release manifest" "grep -q 'kind: Deployment' /course/helm-98/manifest.yaml && grep -q 'kind: Service' /course/helm-98/manifest.yaml"
run "The Service exists again" 'kubectl -n hx-drift get service frontend-hello'
