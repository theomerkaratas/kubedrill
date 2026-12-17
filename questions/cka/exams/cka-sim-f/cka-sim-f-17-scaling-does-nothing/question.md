# Scaling does nothing

This task has its own small cluster on the machine `kube-scale`. Log in with `ssh kube-scale`; `kubectl` is ready to use there.

Deployment `edge-proxy` in Namespace `f-scale` of that cluster needs `3` replicas. Scale it.

Did the number of Pods change? Troubleshoot and fix the problem, so that all 3 replicas are running.

<details>
<summary>Hint</summary>

Who turns a replica count into Pods? Check the Pods in `kube-system`, then the static Pod manifests.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-scale "kubectl -n f-scale scale deployment edge-proxy --replicas=3
sed -i 's|kube-contro1ler-manager$|kube-controller-manager|' /etc/kubernetes/manifests/kube-controller-manager.yaml
kubectl -n f-scale rollout status deployment edge-proxy --timeout=240s"
```

</details>
