source /questions/_shared/exam.sh
eq "Container nginx" autoscaling-38 hpa/front '{.spec.metrics[0].containerResource.container}' nginx
eq "65%" autoscaling-38 hpa/front '{.spec.metrics[0].containerResource.target.averageUtilization}' 65
