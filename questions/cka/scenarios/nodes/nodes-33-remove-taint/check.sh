source /questions/_shared/exam.sh
run "The taint is gone" '! kubectl get node cka-worker -o jsonpath="{.spec.taints[*].key}" | grep -q maint-33'
