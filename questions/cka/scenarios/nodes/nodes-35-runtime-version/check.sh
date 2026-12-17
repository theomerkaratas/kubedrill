source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodes/35/runtime.txt)" = "$(kubectl get node cka-worker -o jsonpath="{.status.nodeInfo.containerRuntimeVersion}")" ]'
