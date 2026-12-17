source /questions/_shared/learn.sh
check "Pod raven-web exists" is project-raven pod/raven-web '{.spec.containers[0].image}' 'nginx:1-alpine'
check "iptables.txt has the rules of the Service" on "$CONTROLPLANE" "grep -q -- '-A KUBE' /course/sim-b/14/iptables.txt && grep -q 'project-raven/raven-svc' /course/sim-b/14/iptables.txt"
gone() { ! kubectl -n project-raven get service raven-svc; }
check "Service raven-svc is deleted again" gone
