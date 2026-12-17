source /questions/_shared/exam.sh
eq "CPU request" kx-req deployment/web '{.spec.template.spec.containers[0].resources.requests.cpu}' 50m
eq "Memory request" kx-req deployment/web '{.spec.template.spec.containers[0].resources.requests.memory}' 64Mi
