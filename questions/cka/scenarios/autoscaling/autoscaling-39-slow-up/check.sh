source /questions/_shared/exam.sh
eq "120 seconds" autoscaling-39 hpa/queue '{.spec.behavior.scaleUp.stabilizationWindowSeconds}' 120
