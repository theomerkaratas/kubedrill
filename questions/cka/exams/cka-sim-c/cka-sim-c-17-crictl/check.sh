source /questions/_shared/learn.sh
check "Pod bison-web has label tier=internal" is project-bison pod/bison-web '{.metadata.labels.tier}' 'internal'
check "It runs on cka-control-plane" is project-bison pod/bison-web '{.spec.nodeName}' 'cka-control-plane'
id_ok() { on "$CONTROLPLANE" 'id=$(crictl ps -q --label io.kubernetes.pod.name=bison-web --label io.kubernetes.pod.namespace=project-bison); [ -n "$id" ] && grep -q "${id:0:12}" /course/sim-c/17/container.txt'; }
check "container.txt has the container ID" id_ok
check "container.txt has the runtime type" on "$CONTROLPLANE" "grep -q 'io.containerd.runc.v2' /course/sim-c/17/container.txt"
check "container.log has the httpd logs" on "$CONTROLPLANE" "grep -Eqi 'httpd|apache' /course/sim-c/17/container.log"
