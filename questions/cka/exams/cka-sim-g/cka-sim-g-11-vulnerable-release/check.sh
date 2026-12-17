source /questions/_shared/exam.sh
run "harbor-page is uninstalled" 'out=$(helm list -n g-team-b -q) && ! grep -qx harbor-page <<<"$out"'
run "No Deployment uses banner:v1" 'out=$(kubectl get deploy -A -o jsonpath="{.items[*].spec.template.spec.containers[*].image}") && ! grep -q "banner:v1" <<<"$out"'
check "meadow-page was not removed" deployed g-team-a meadow-page
check "canyon-page was not removed" deployed g-team-c canyon-page
