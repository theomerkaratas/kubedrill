# Pending forever

This exercise has its own single-node cluster on the machine `kube-new`, so you can break and fix things freely. **Prepare environment takes a minute or two**, because it builds that cluster.

```bash
ssh kube-new
```

On that cluster Deployment `web` was created, but its Pod stays `Pending`, and `kubectl describe pod` shows no events at all.

Find the broken component and fix it, so that `web` runs. Do not assign the Pod to a node by hand.

<details>
<summary>Hint 1</summary>

No events at all means that nothing has even tried to schedule the Pod. Who should have? `kubectl -n kube-system get pods`

</details>

<details>
<summary>Hint 2</summary>

The control plane components are static Pods. Their manifests are in `/etc/kubernetes/manifests`.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new 'bash -s' <<'EOF'
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl -n kube-system get pods
grep -A3 'command:' /etc/kubernetes/manifests/kube-scheduler.yaml

sed -i 's|- kube-schedulr$|- kube-scheduler|' /etc/kubernetes/manifests/kube-scheduler.yaml
kubectl rollout status deployment/web --timeout=240s
EOF
```

The kubelet watches the manifest directory. Saving the fixed file is enough, there is nothing to apply or restart.

</details>
