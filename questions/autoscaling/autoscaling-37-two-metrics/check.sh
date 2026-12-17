source /questions/_shared/exam.sh
eq "CPU 60" autoscaling-37 hpa/mix '{.spec.metrics[?(@.resource.name=="cpu")].resource.target.averageUtilization}' 60
eq "Memory 80" autoscaling-37 hpa/mix '{.spec.metrics[?(@.resource.name=="memory")].resource.target.averageUtilization}' 80
