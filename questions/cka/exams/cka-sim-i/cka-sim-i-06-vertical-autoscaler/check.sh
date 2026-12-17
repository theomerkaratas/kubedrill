source /questions/_shared/exam.sh
V=verticalpodautoscalers.autoscaling.k8s.io/reporting-vpa
eq "It targets a Deployment" i-reporting $V '{.spec.targetRef.kind}' Deployment
eq "It targets reporting-engine" i-reporting $V '{.spec.targetRef.name}' reporting-engine
like "Update mode is Recreate" i-reporting $V '{.spec.updatePolicy.updateMode}' '^(Recreate|Auto)$'
