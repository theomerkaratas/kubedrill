source /questions/_shared/exam.sh
eq "It still wants nginx:1.27-alpine" h-slate deploy/slate-api '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
soon "It is up to date" '[ "$(kubectl -n h-slate get deploy slate-api -o jsonpath="{.status.updatedReplicas}")" = 1 ]'
