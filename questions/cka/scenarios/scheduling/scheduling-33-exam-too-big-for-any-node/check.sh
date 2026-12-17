source /questions/_shared/exam.sh
eq "Requests 200m" sx-ai deployment/embed '{.spec.template.spec.containers[0].resources.requests.cpu}' 200m
up "embed is running" sx-ai deployment/embed
