source /questions/_shared/exam.sh
run "Runtime" '[ "$(tr -d "[:space:]" < /course/nodes-28/runtime)" = "$(kubectl get node cka-worker -o jsonpath={.status.nodeInfo.containerRuntimeVersion})" ]'
run "Kubelet" '[ "$(tr -d "[:space:]" < /course/nodes-28/kubelet)" = "$(kubectl get node cka-worker -o jsonpath={.status.nodeInfo.kubeletVersion})" ]'
