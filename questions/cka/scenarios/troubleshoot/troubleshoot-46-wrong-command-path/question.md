# The binary that isn't there

Deployment `pinger` in `troubleshoot-46` never starts its container. Fix it so that it runs `sleep infinity`.

<details>
<summary>Hint</summary>

`kubectl describe pod` shows the error from the runtime.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-46 patch deploy pinger --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/command","value":["sleep","infinity"]}]'
kubectl -n troubleshoot-46 rollout status deploy pinger --timeout=180s
```

</details>
