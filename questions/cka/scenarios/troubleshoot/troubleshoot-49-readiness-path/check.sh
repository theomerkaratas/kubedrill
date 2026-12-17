source /questions/_shared/exam.sh
up "docs is ready" troubleshoot-49 deploy/docs
like "The probe is still there" troubleshoot-49 deploy/docs '{.spec.template.spec.containers[0].readinessProbe.httpGet.port}' '^80$'
