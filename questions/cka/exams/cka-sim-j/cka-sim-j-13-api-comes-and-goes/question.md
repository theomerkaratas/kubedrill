# An API server that comes and goes

There is a small second cluster on the machine `kube-new` (`ssh kube-new`, kubeconfig `/etc/kubernetes/admin.conf`).

`kubectl` against it works from time to time, but `The connection to the server was refused` keeps coming back. Its `kube-apiserver` and its `kube-controller-manager` are restarting continuously. Troubleshoot and fix both.

(That cluster has no CNI plugin, so its node staying `NotReady` is fine.)

<details>
<summary>Hint</summary>

A healthy process that is restarted again and again is often being killed. Compare the `livenessProbe` in each manifest with the port the component really serves on.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new "sed -i -E 's/port: 6444/port: 6443/; s/port: probe-port/port: 6443/' /etc/kubernetes/manifests/kube-apiserver.yaml
sed -i -E 's/port: 10267/port: 10257/' /etc/kubernetes/manifests/kube-controller-manager.yaml"
for i in $(seq 60); do
  ssh kube-new "kubectl --kubeconfig /etc/kubernetes/admin.conf --request-timeout=5s get nodes" && break
  sleep 4
done
```

</details>
