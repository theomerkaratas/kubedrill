# Nothing happens

This exercise has its own single-node cluster on the machine `kube-new`, so you can break and fix things freely. **Prepare environment takes a minute or two**, because it builds that cluster.

```bash
ssh kube-new
```

On that cluster, Deployment `api` was created a while ago. There is no ReplicaSet and no Pod, and no error either.

Find the broken component and fix it, so that `api` runs.

<details>
<summary>Hint 1</summary>

Which component turns a Deployment into a ReplicaSet, and a ReplicaSet into Pods?

</details>

<details>
<summary>Hint 2</summary>

Read the logs of the crashing component: `kubectl -n kube-system logs kube-controller-manager-kube-new`. Then look at the flags in its static Pod manifest.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new 'bash -s' <<'EOF'
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl -n kube-system get pods
ls /etc/kubernetes/*.conf
grep kubeconfig /etc/kubernetes/manifests/kube-controller-manager.yaml

sed -i 's|--kubeconfig=/etc/kubernetes/controller-mgr.conf|--kubeconfig=/etc/kubernetes/controller-manager.conf|' /etc/kubernetes/manifests/kube-controller-manager.yaml
kubectl rollout status deployment/api --timeout=240s
EOF
```

The API server only stores objects. Without the controller manager nobody acts on them, and nobody is there to report an error.

</details>
