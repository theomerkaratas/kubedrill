source /questions/_shared/exam.sh
run "The error was saved" 'grep -q LISTEN_PORT /course/sim-d/1/crash.log'
eq "Still using busybox:1.36" d-billing deploy/billing-api '{.spec.template.spec.containers[0].image}' busybox:1.36
eq "The Pod is ready" d-billing deploy/billing-api '{.status.readyReplicas}' 1
