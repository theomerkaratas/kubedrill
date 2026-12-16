source /questions/_shared/troubleshoot.sh
running_new() { [ "$(kubectl -n ts-blog get pods -l app=blog -o jsonpath='{.items[*].spec.containers[0].image}')" = nginx:1.27-alpine ]; }
unpaused() { [ "$(kubectl -n ts-blog get deployment blog -o jsonpath='{.spec.paused}')" != true ]; }
check "Deployment blog is not paused" unpaused
check "Deployment blog is rolled out" rolled_out ts-blog blog
check "The running Pod uses nginx:1.27-alpine" running_new
