source /questions/_shared/exam.sh
eq "Scale up is disabled" autoscaling-36 hpa/jobs '{.spec.behavior.scaleUp.selectPolicy}' Disabled
