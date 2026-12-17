source /questions/_shared/exam.sh
eq "Request is 80m" autoscaling-34 deploy/calc '{.spec.template.spec.containers[0].resources.requests.cpu}' 80m
up "calc is ready" autoscaling-34 deploy/calc
