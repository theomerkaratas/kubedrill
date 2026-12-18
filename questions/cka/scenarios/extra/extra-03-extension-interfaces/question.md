# The interfaces of a node

Kubernetes talks to a container runtime (CRI), a network plugin (CNI) and storage drivers (CSI). Collect, for the control plane node `cka-control-plane`:

- `/course/extra-03/socket`: the CRI endpoint the kubelet of this node is configured with (the full `unix://...` value)
- `/course/extra-03/runtime`: the runtime and its version, as the Node reports it
- `/course/extra-03/cni`: the name of the CNI configuration file in `/etc/cni/net.d`
- `/course/extra-03/csi`: how many CSI drivers are registered in the cluster

<details>
<summary>Hint</summary>

The kubelet configuration is in `/var/lib/kubelet/config.yaml`. The Node reports its runtime in `status.nodeInfo`. CSI drivers are cluster objects.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/extra-03
grep '^containerRuntimeEndpoint:' /var/lib/kubelet/config.yaml | sed 's/^[^:]*: *//' > /course/extra-03/socket
kubectl get node cka-control-plane -o jsonpath='{.status.nodeInfo.containerRuntimeVersion}' > /course/extra-03/runtime
ls /etc/cni/net.d > /course/extra-03/cni
kubectl get csidrivers --no-headers | wc -l > /course/extra-03/csi
```

</details>
