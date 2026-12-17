source /questions/_shared/learn.sh
check "Pod swift-web exists" is project-swift pod/swift-web '{.spec.containers[0].image}' 'nginx:1-alpine'
check "iptables.txt has the rules of the Service" on "$CONTROLPLANE" "grep -q -- '-A KUBE' /course/sim-c/8/iptables.txt && grep -q 'project-swift/swift-svc' /course/sim-c/8/iptables.txt"
gone() { ! kubectl -n project-swift get service swift-svc; }
check "Service swift-svc is deleted again" gone
