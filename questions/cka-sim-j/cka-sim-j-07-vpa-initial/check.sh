source /questions/_shared/exam.sh
V=verticalpodautoscalers.autoscaling.k8s.io/store-vpa
eq "apps/v1" j-caching $V '{.spec.targetRef.apiVersion}' apps/v1
eq "It targets a StatefulSet" j-caching $V '{.spec.targetRef.kind}' StatefulSet
eq "It targets store-cache" j-caching $V '{.spec.targetRef.name}' store-cache
eq "Update mode is Initial" j-caching $V '{.spec.updatePolicy.updateMode}' Initial
