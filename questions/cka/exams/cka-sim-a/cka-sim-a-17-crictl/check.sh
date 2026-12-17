source /questions/_shared/learn.sh
check "Pod lynx-web has label tier=edge" is project-lynx pod/lynx-web '{.metadata.labels.tier}' 'edge'
check "It runs on cka-control-plane" is project-lynx pod/lynx-web '{.spec.nodeName}' 'cka-control-plane'
id_ok() { on "$CONTROLPLANE" 'id=$(crictl ps -q --label io.kubernetes.pod.name=lynx-web --label io.kubernetes.pod.namespace=project-lynx); [ -n "$id" ] && grep -q "${id:0:12}" /course/sim-a/17/container.txt'; }
check "container.txt has the container ID" id_ok
check "container.txt has the runtime type" on "$CONTROLPLANE" "grep -q 'io.containerd.runc.v2' /course/sim-a/17/container.txt"
check "container.log has the httpd logs" on "$CONTROLPLANE" "grep -Eqi 'httpd|apache' /course/sim-a/17/container.log"
