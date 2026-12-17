source /questions/_shared/learn.sh
check "Session affinity is ClientIP" is sv09 service/web '{.spec.sessionAffinity}' ClientIP
check "The timeout is 600 seconds" is sv09 service/web '{.spec.sessionAffinityConfig.clientIP.timeoutSeconds}' 600
