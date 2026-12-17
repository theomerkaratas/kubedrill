# CreateContainerConfigError

Deployment `web` in Namespace `ts25` is stuck in `CreateContainerConfigError`. Secret `creds` exists and is correct. Fix the Deployment.

<details>
<summary>Hint 1</summary>

Compare the key in `secretKeyRef` with the keys of the Secret.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts25 patch deploy web --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/env/0/valueFrom/secretKeyRef/key","value":"password"}]'
kubectl -n ts25 rollout status deploy/web --timeout=180s
```

The reference said `passwd`, the Secret has `password`.

</details>
