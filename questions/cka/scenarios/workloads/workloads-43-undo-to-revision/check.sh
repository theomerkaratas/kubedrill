source /questions/_shared/exam.sh
eq "nginx:1.25-alpine again" workloads-43 deploy/edge '{.spec.template.spec.containers[0].image}' nginx:1.25-alpine
up "edge is ready" workloads-43 deploy/edge
