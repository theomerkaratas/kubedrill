source /questions/_shared/learn.sh
p() { file_is /course/nd08/version.txt "$(kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.kubeletVersion}')"; }
check "version.txt has the kubelet version" p
