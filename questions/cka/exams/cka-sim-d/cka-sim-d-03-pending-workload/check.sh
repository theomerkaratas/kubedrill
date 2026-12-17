source /questions/_shared/exam.sh
run "The scheduler message was saved" 'grep -qi "insufficient" /course/sim-d/3/reason'
eq "CPU request is a quarter of a core" d-media deploy/render '{.spec.template.spec.containers[0].resources.requests.cpu}' 250m
eq "Memory request is 128Mi" d-media deploy/render '{.spec.template.spec.containers[0].resources.requests.memory}' 128Mi
eq "Both replicas are ready" d-media deploy/render '{.status.readyReplicas}' 2
