# Dead kubelet

This exercise has its own single-node cluster on the machine `kube-new`, so you can break and fix things freely. **Prepare environment takes a minute or two**, because it builds that cluster.

```bash
ssh kube-new
```

The kubelet on `kube-new` stopped working after a configuration change. Find the cause, fix it and make sure the node is `Ready`.

<details>
<summary>Hint 1</summary>

On the node: `systemctl status kubelet`, then `journalctl -u kubelet -n 40`.

</details>

<details>
<summary>Hint 2</summary>

The log names a file which does not exist. Compare it with `ls /etc/kubernetes/pki`. The kubelet's configuration is `/var/lib/kubelet/config.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new 'bash -s' <<'EOF'
journalctl -u kubelet --no-pager -n 40 | grep -i 'ca.cert' | tail -2

sed -i 's|/etc/kubernetes/pki/ca.cert|/etc/kubernetes/pki/ca.crt|' /var/lib/kubelet/config.yaml
systemctl reset-failed kubelet
systemctl restart kubelet

export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl wait --for=condition=Ready node/kube-new --timeout=120s
sleep 10
EOF
```

When the kubelet is down, `kubectl` can tell you *that* a node is unhealthy but never *why*. For the why you have to go to the node.

</details>
