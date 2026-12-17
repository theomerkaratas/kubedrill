source /questions/_shared/exam.sh
eq "Request is 400m" resources-14 deploy/render '{.spec.template.spec.containers[0].resources.requests.cpu}' 400m
up "render is ready" resources-14 deploy/render
