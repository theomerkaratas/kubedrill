source /questions/_shared/learn.sh
check "code.txt has the status for an anonymous read of kubeadm-config" file_is /course/ka17/code.txt 403
c_server_txt() { local want; want=$(on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf kubectl -n kube-public get cm cluster-info -o jsonpath='"'"'{.data.kubeconfig}'"'"' | awk '"'"'$1=="server:" {print $2}'"'"'') && [ -n "$want" ] && file_is /course/ka17/server.txt "$(echo "$want" | tr -d '[:space:]')"; }
check 'server.txt has the API server URL' c_server_txt
