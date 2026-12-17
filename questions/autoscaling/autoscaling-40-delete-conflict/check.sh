source /questions/_shared/exam.sh
gone "app-old is gone" autoscaling-40 hpa/app-old
eq "app-new remains" autoscaling-40 hpa/app-new '{.spec.maxReplicas}' 12
