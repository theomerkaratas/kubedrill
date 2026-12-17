source /questions/_shared/exam.sh
eq "Target kind" autoscaling-35 hpa/store '{.spec.scaleTargetRef.kind}' StatefulSet
eq "max 6" autoscaling-35 hpa/store '{.spec.maxReplicas}' 6
