source /questions/_shared/learn.sh
rt() { file_is /course/mo09/runtime.txt "$(kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.containerRuntimeVersion}')"; }
check "runtime.txt has the runtime of cka-worker" rt
