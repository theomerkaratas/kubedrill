source /questions/_shared/exam.sh
like "A startup probe exists" tx-erp deployment/erp '{.spec.template.spec.containers[0].startupProbe}' 'periodSeconds'
eq "The liveness probe is unchanged" tx-erp deployment/erp '{.spec.template.spec.containers[0].livenessProbe.periodSeconds}' 3
up "erp is ready" tx-erp deployment/erp
