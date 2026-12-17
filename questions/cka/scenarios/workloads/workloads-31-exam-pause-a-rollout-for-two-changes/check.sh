source /questions/_shared/exam.sh
eq "New image" wx-api deployment/api '{.spec.template.spec.containers[0].image}' nginx:1.28-alpine
eq "MODE=prod" wx-api deployment/api '{.spec.template.spec.containers[0].env[?(@.name=="MODE")].value}' prod
soon "It is revision 2" '[ "$(kubectl -n wx-api get deploy api -o jsonpath="{.metadata.annotations.deployment\.kubernetes\.io/revision}")" = 2 ]'
