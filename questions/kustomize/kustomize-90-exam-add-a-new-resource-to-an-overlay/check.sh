source /questions/_shared/exam.sh
eq "min 2" kx-hpa hpa/web '{.spec.minReplicas}' 2
eq "max 6" kx-hpa hpa/web '{.spec.maxReplicas}' 6
eq "65% CPU" kx-hpa hpa/web '{.spec.metrics[0].resource.target.averageUtilization}' 65
run "The base has no HPA" "! grep -rq HorizontalPodAutoscaler /course/kustomize-90/base"
