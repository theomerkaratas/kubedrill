Almost everything in Kubernetes is a Pod. **The kubelet can't be**, because it is the thing that starts Pods.

```text
systemd                  starts and restarts
   └── kubelet           reads  /var/lib/kubelet/config.yaml
         └── containerd  asked to run containers
               ├── kube-apiserver   (static Pod)
               ├── etcd             (static Pod)
               └── your Pods
```

This tells you where to look when things break:
- a **Pod** is broken: `kubectl describe`, `kubectl logs`
- the **kubelet** is broken: `systemctl status kubelet`, `journalctl -u kubelet`
