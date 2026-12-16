"Which Kubernetes version is this?" has several answers, because the parts are upgraded separately:

```text
kubeadm version        the installer tool
kubectl version        "Server Version" = the API server
kubectl get nodes      VERSION column   = the kubelet of each node
```

One rule explains the whole upgrade procedure: **nothing may be newer than the API server.** A kubelet may lag behind it (up to three minor versions), but never lead.

```text
1. upgrade kubeadm                 the tool that does the upgrade
2. kubeadm upgrade apply           control plane, so the API server goes first
3. drain, upgrade kubelet, uncordon   then the nodes, one by one
```
