source /questions/_shared/exam.sh
run "socket is the CRI endpoint of the kubelet" 'want=$(grep "^containerRuntimeEndpoint:" /var/lib/kubelet/config.yaml | sed "s/^[^:]*: *//"); [ -n "$want" ] && [ "$(tr -d "[:space:]" < /course/extra-03/socket)" = "$want" ]'
run "runtime and version are right" '[ -s /course/extra-03/runtime ] && [ "$(cat /course/extra-03/runtime | tr -d "[:space:]")" = "$(kubectl get node cka-control-plane -o jsonpath="{.status.nodeInfo.containerRuntimeVersion}")" ]'
run "cni is the file in /etc/cni/net.d" '[ "$(cat /course/extra-03/cni | tr -d "[:space:]")" = "$(ls /etc/cni/net.d | head -n 1)" ]'
run "csi is the number of drivers" '[ "$(cat /course/extra-03/csi | tr -d "[:space:]")" = "$(kubectl get csidrivers --no-headers | wc -l | tr -d "[:space:]")" ]'
