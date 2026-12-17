source /questions/_shared/exam.sh
eq "min 2" autoscaling-31 hpa/web '{.spec.minReplicas}' 2
eq "max 7" autoscaling-31 hpa/web '{.spec.maxReplicas}' 7
eq "60%" autoscaling-31 hpa/web '{.spec.metrics[0].resource.target.averageUtilization}' 60
