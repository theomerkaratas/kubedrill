# Where did the cluster write down its settings?

You need the network ranges of this cluster for a firewall request.

1. Find them in the ConfigMap `kubeadm-config` in Namespace `kube-system`
2. Write the Pod range into `/course/ka15/pods.txt` and the Service range into `/course/ka15/services.txt`, only the CIDR in each
3. Sanity check: do the IPs in `kubectl get pods -A -o wide` and `kubectl get svc -A` fit into those ranges?

<details>
<summary>Hint 1</summary>

`kubectl -n kube-system get configmap kubeadm-config -o yaml`

</details>

<details>
<summary>Hint 2</summary>

Look for `podSubnet` and `serviceSubnet` under `networking`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap kubeadm-config -o yaml

kubectl -n kube-system get cm kubeadm-config -o yaml | awk '/podSubnet:/ {print $2}' > /course/ka15/pods.txt
kubectl -n kube-system get cm kubeadm-config -o yaml | awk '/serviceSubnet:/ {print $2}' > /course/ka15/services.txt
```

Pods and Services get their addresses from two different ranges that must not overlap, neither with each other nor with your company network.

</details>
