source /questions/_shared/exam.sh
eq "The ConfigMap has BADGE_COLOR=teal" l-badge configmap/badge-config '{.data.BADGE_COLOR}' teal
run "The Deployment reads from badge-config" 'kubectl -n l-badge get deploy badge-web -o jsonpath="{.spec.template.spec.containers[0]}" | grep -q badge-config'
soon "The variable is teal in the running Pod" '[ "$(kubectl -n l-badge exec deploy/badge-web -- printenv BADGE_COLOR)" = teal ]'
