source /questions/_shared/exam.sh
as='--as=system:serviceaccount:team-corvus:janitor'
run "janitor can delete jobs" "kubectl auth can-i delete jobs.batch -n team-corvus $as"
run "janitor cannot delete pods" "kubectl -n team-corvus get sa janitor >/dev/null && ! kubectl auth can-i delete pods -n team-corvus $as"
run "janitor cannot delete jobs elsewhere" "kubectl -n team-corvus get sa janitor >/dev/null && ! kubectl auth can-i delete jobs.batch -n default $as"
C=cronjob/cleanup
eq "It runs every day at 03:30" team-corvus $C '{.spec.schedule}' '30 3 * * *'
eq "Two runs never overlap" team-corvus $C '{.spec.concurrencyPolicy}' Forbid
eq "2 successful Jobs are kept" team-corvus $C '{.spec.successfulJobsHistoryLimit}' 2
eq "It runs as janitor" team-corvus $C '{.spec.jobTemplate.spec.template.spec.serviceAccountName}' janitor
