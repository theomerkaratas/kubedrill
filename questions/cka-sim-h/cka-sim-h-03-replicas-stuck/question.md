# The second replica never appears

There is a small separate cluster on the machine `kube-new`. Log in with `ssh kube-new` (its admin kubeconfig is `/etc/kubernetes/admin.conf`).

Deployment `ledger-api` in its `default` Namespace was scaled to `2` replicas, but the current count is still `1`. Troubleshoot it, so that the current count equals the desired count.

(That cluster has no CNI plugin, so Pods do not need to become Ready.)

<details>
<summary>Hint</summary>

Which component creates Pods for a changed replica count? Look at its Pod in `kube-system` and at its manifest.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new "sed -i 's|kube-contro1ler-manager$|kube-controller-manager|' /etc/kubernetes/manifests/kube-controller-manager.yaml"
for i in $(seq 60); do
  [ "$(ssh kube-new "kubectl --kubeconfig /etc/kubernetes/admin.conf get deploy ledger-api -o jsonpath='{.status.replicas}'")" = 2 ] && break
  sleep 4
done
```

</details>
