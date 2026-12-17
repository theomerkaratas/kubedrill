source /questions/_shared/exam.sh
eq "ClientIP affinity" dx-cart service/cart '{.spec.sessionAffinity}' ClientIP
eq "600 seconds" dx-cart service/cart '{.spec.sessionAffinityConfig.clientIP.timeoutSeconds}' 600
