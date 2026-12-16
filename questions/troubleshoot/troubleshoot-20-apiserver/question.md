# The connection to the server was refused

This exercise has its own single-node cluster on the machine `kube-new`, so you can break and fix things freely. **Prepare environment takes a minute or two**, because it builds that cluster.

```bash
ssh kube-new
```

On that machine every `kubectl` command fails with `connection refused`. Bring the control plane back.

<details>
<summary>Hint 1</summary>

Without an API server there is no `kubectl logs`. Talk to the container runtime instead: `crictl ps -a`, `crictl logs <id>`. The logs are also in `/var/log/pods`.

</details>

<details>
<summary>Hint 2</summary>

The API server says which address it fails to connect to. Compare it with what etcd listens on in `/etc/kubernetes/manifests/etcd.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new 'bash -s' <<'EOF'
crictl ps -a --name kube-apiserver
grep -E 'etcd-servers' /etc/kubernetes/manifests/kube-apiserver.yaml
grep -E 'listen-client-urls' /etc/kubernetes/manifests/etcd.yaml

sed -i 's|--etcd-servers=https://127.0.0.1:2397|--etcd-servers=https://127.0.0.1:2379|' /etc/kubernetes/manifests/kube-apiserver.yaml

export KUBECONFIG=/etc/kubernetes/admin.conf
for i in $(seq 90); do kubectl get --raw=/readyz --request-timeout=2s >/dev/null 2>&1 && break; sleep 2; done
kubectl get nodes
EOF
```

After editing a static Pod manifest it can take a minute until the new Pod is up. `watch crictl ps` shows it coming back.

</details>
