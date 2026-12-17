# Change TLS versions of a proxy

Deployment `proxy` in Namespace `cx-edge` reads its nginx configuration from ConfigMap `proxy-conf`, which currently allows `TLSv1.2 TLSv1.3`. Change it so that **only `TLSv1.3`** is allowed, and make sure the running Pods are replaced.

<details>
<summary>Hint</summary>

Editing the ConfigMap is not enough for a process that reads it once. `kubectl rollout restart`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cx-edge get cm proxy-conf -o yaml | sed 's/TLSv1.2 TLSv1.3/TLSv1.3/' | kubectl apply -f -
kubectl -n cx-edge rollout restart deploy proxy
kubectl -n cx-edge rollout status deploy proxy --timeout=150s
```

</details>
