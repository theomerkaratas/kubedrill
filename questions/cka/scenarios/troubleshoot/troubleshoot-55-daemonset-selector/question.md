# A DaemonSet with no Pods

DaemonSet `agent` in `troubleshoot-55` shows `DESIRED 0`. It should run on `cka-worker`. Fix it without labelling nodes.

<details>
<summary>Hint</summary>

Look at the nodeSelector.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-55 patch ds agent --type=json -p '[{"op":"remove","path":"/spec/template/spec/nodeSelector"}]'
kubectl -n troubleshoot-55 rollout status ds agent --timeout=180s
```

</details>
