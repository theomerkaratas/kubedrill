source /questions/_shared/exam.sh
run "The annotation is set" '[ "$(kubectl get node cka-worker -o jsonpath="{.metadata.annotations.kubedrill\.io/rack-34}")" = b12 ]'
