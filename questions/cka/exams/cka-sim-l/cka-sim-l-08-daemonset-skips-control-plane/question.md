# A DaemonSet that skips the control plane

DaemonSet `log-collector` in Namespace `l-collect` is supposed to collect logs from **all** nodes, including the control plane. At the moment it creates no Pod on `cka-control-plane`. Fix it.

<details>
<summary>Hint</summary>

What does the control plane node have that the worker doesn't? `kubectl describe node cka-control-plane`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n l-collect patch daemonset log-collector -p '{"spec":{"template":{"spec":{"tolerations":[{"key":"node-role.kubernetes.io/control-plane","operator":"Exists","effect":"NoSchedule"}]}}}}'
kubectl -n l-collect rollout status daemonset log-collector --timeout=180s
```

</details>
