source /questions/_shared/exam.sh
run "review.yaml has the namespaced Deployment" "grep -q 'namespace: kx-review' /course/kustomize-92/review.yaml && grep -q 'kind: Deployment' /course/kustomize-92/review.yaml"
gone "Nothing was applied" kx-review deployment/web
