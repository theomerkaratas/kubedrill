source /questions/_shared/exam.sh
eq "Limit is 128Mi" tx-report deployment/report '{.spec.template.spec.containers[0].resources.limits.memory}' 128Mi
up "report is ready" tx-report deployment/report
