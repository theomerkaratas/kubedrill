source /questions/_shared/exam.sh
eq "d-payments has value 74199" default priorityclass/d-payments '{.value}' 74199
run "It is not the global default" '[ "$(kubectl get priorityclass d-payments -o jsonpath="{.globalDefault}")" != true ]'
eq "ledger uses it" d-finance deploy/ledger '{.spec.template.spec.priorityClassName}' d-payments
up "The rollout is complete" d-finance deploy/ledger
