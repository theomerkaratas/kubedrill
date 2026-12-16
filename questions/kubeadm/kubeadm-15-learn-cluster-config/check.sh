source /questions/_shared/learn.sh
c_pods_txt() { local want; want=$(on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf kubectl -n kube-system get cm kubeadm-config -o yaml | awk '"'"'/podSubnet:/ {print $2}'"'"'') && [ -n "$want" ] && file_is /course/ka15/pods.txt "$(echo "$want" | tr -d '[:space:]')"; }
check 'pods.txt has the Pod CIDR' c_pods_txt
c_services_txt() { local want; want=$(on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf kubectl -n kube-system get cm kubeadm-config -o yaml | awk '"'"'/serviceSubnet:/ {print $2}'"'"'') && [ -n "$want" ] && file_is /course/ka15/services.txt "$(echo "$want" | tr -d '[:space:]')"; }
check 'services.txt has the Service CIDR' c_services_txt
