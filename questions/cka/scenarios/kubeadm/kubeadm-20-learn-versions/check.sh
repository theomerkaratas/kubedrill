source /questions/_shared/learn.sh
c_kubeadm_txt() { local want; want=$(on "$CONTROLPLANE" 'kubeadm version -o short') && [ -n "$want" ] && file_is /course/ka20/kubeadm.txt "$(echo "$want" | tr -d '[:space:]')"; }
check 'kubeadm.txt has the kubeadm version' c_kubeadm_txt
c_apiserver_txt() { local want; want=$(on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf kubectl version -o json | awk -F'"'"'"'"'"' '"'"'/serverVersion/ {s=1} s && /gitVersion/ {print $4; exit}'"'"'') && [ -n "$want" ] && file_is /course/ka20/apiserver.txt "$(echo "$want" | tr -d '[:space:]')"; }
check 'apiserver.txt has the API server version' c_apiserver_txt
c_worker_txt() { local want; want=$(on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf kubectl get node cka-worker -o jsonpath='"'"'{.status.nodeInfo.kubeletVersion}'"'"'') && [ -n "$want" ] && file_is /course/ka20/worker.txt "$(echo "$want" | tr -d '[:space:]')"; }
check 'worker.txt has the kubelet version of cka-worker' c_worker_txt
