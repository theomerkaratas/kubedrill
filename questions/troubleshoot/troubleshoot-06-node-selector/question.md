# Copied from another cluster

Deployment `trainer` in Namespace `ts-ml` was copied over from the GPU cluster. Here its Pod stays `Pending`.

This cluster has no GPUs and the app does not need one. Make it run. **Do not change any nodes.**

<details>
<summary>Hint 1</summary>

Compare what the Pod asks for with `kubectl get nodes --show-labels`.

</details>

<details>
<summary>Hint 2</summary>

Remove the `nodeSelector` from the Pod template.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-ml describe pods | grep -A5 Events

kubectl -n ts-ml patch deployment trainer --type=json -p '[{"op":"remove","path":"/spec/template/spec/nodeSelector"}]'
kubectl -n ts-ml rollout status deployment/trainer --timeout=150s
```

`didn't match Pod's node affinity/selector` in the Events points at `nodeSelector` or `nodeAffinity`.

</details>
