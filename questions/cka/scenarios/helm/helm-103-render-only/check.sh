source /questions/_shared/exam.sh
run "The rendered Deployment is in the file" 'grep -q "name: preview-hello" /course/helm/103/rendered.yaml'
run "No release was installed" '[ -z "$(helm list -n helm-103 -q)" ]'
