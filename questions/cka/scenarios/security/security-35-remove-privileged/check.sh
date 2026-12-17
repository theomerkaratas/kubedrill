source /questions/_shared/exam.sh
like "Not privileged" security-35 deploy/scraper '{.spec.template.spec.containers[0].securityContext.privileged}' '^(false)?$'
eq "No escalation" security-35 deploy/scraper '{.spec.template.spec.containers[0].securityContext.allowPrivilegeEscalation}' false
up "scraper is ready" security-35 deploy/scraper
