source /questions/_shared/exam.sh
eq "250m per Pod" autoscaling-33 hpa/api '{.spec.metrics[0].resource.target.averageValue}' 250m
