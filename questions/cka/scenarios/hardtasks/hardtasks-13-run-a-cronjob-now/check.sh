source /questions/_shared/constraint.sh
eq "nightly is suspended" hard-reports cronjob/nightly '{.spec.suspend}' true
eq "nightly-manual has completed" hard-reports job/nightly-manual '{.status.succeeded}' 1
run "report.txt has the output" 'grep -qx "revenue=48213" /course/hard/13/report.txt'
frozen "Schedule and template are unchanged" h13 cronjob/nightly hard-reports '{.metadata.uid} {.spec.schedule} {.spec.jobTemplate}'
