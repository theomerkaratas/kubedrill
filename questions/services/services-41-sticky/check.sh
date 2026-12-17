source /questions/_shared/exam.sh
eq "ClientIP" services-41 svc/app '{.spec.sessionAffinity}' ClientIP
eq "900 seconds" services-41 svc/app '{.spec.sessionAffinityConfig.clientIP.timeoutSeconds}' 900
