source /questions/_shared/exam.sh
eq "The probe is still there" tx-search deployment/search '{.spec.template.spec.containers[0].readinessProbe.httpGet.port}' 80
up "search is ready" tx-search deployment/search
