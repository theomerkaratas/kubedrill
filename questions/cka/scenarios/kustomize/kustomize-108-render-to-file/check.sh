source /questions/_shared/exam.sh
run "The prod output is saved" 'grep -q "name: prod-web" /course/kustomize/108/prod.yaml'
run "Nothing was applied" '[ -z "$(kubectl -n kustomize-108 get deploy -o name)" ]'
