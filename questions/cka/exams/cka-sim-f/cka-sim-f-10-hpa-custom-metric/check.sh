source /questions/_shared/exam.sh
H=hpa/orders-hpa
eq "It targets orders-api" f-api $H '{.spec.scaleTargetRef.name}' orders-api
eq "Minimum 2" f-api $H '{.spec.minReplicas}' 2
eq "Maximum 12" f-api $H '{.spec.maxReplicas}' 12
eq "Metric is http_requests_per_second" f-api $H '{.spec.metrics[0].pods.metric.name}' http_requests_per_second
eq "Target average is 750" f-api $H '{.spec.metrics[0].pods.target.averageValue}' 750
