source /questions/_shared/exam.sh
eq "max 25" autoscaling-32 hpa/shop '{.spec.maxReplicas}' 25
eq "min is still 3" autoscaling-32 hpa/shop '{.spec.minReplicas}' 3
