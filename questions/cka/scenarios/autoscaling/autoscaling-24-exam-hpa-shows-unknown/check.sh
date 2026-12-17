source /questions/_shared/exam.sh
eq "CPU request is 100m" ux-api deployment/quotes '{.spec.template.spec.containers[0].resources.requests.cpu}' 100m
up "quotes is ready" ux-api deployment/quotes
