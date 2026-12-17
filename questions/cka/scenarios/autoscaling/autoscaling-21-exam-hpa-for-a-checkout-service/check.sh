source /questions/_shared/exam.sh
eq "min" ux-shop hpa/checkout '{.spec.minReplicas}' 2
eq "max" ux-shop hpa/checkout '{.spec.maxReplicas}' 7
eq "65% CPU" ux-shop hpa/checkout '{.spec.metrics[0].resource.target.averageUtilization}' 65
