k='kubectl --kubeconfig /root/.kube/config'
check "The CNI plugin is installed with the Pod network of the cluster" on kube-new "$k -n kube-system get daemonset kindnet -o yaml | grep -q 'value: 10.230.0.0/16'"
check "Node kube-new is Ready" on kube-new "[ \"\$($k get node kube-new -o jsonpath='{.status.conditions[?(@.type==\"Ready\")].status}')\" = True ]"
