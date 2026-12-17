source /questions/_shared/exam.sh
eq "The Service is headless" wx-data service/cache '{.spec.clusterIP}' None
eq "serviceName is cache" wx-data statefulset/cache '{.spec.serviceName}' cache
eq "2 ready replicas" wx-data statefulset/cache '{.status.readyReplicas}' 2
