source /questions/_shared/exam.sh
like "frontend uses an nginx image" ckad-debug-broken-deployments deploy/frontend '{.spec.template.spec.containers[0].image}' '^nginx:'
eq "frontend has 2 replicas" ckad-debug-broken-deployments deploy/frontend '{.spec.replicas}' 2
eq "worker still uses busybox:1.36" ckad-debug-broken-deployments deploy/worker '{.spec.template.spec.containers[0].image}' busybox:1.36
like "worker runs a working command" ckad-debug-broken-deployments deploy/worker '{.spec.template.spec.containers[0].command}' 'echo'
up "frontend is rolled out" ckad-debug-broken-deployments deploy/frontend
up "worker is rolled out" ckad-debug-broken-deployments deploy/worker
