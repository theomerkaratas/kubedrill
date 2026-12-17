source /questions/_shared/exam.sh
eq "70% CPU" px-scale hpa/web '{.spec.metrics[0].resource.target.averageUtilization}' 70
eq "max 5" px-scale hpa/web '{.spec.maxReplicas}' 5
