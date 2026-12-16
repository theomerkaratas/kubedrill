# Something is missing

Deployment `indexer` in Namespace `ts-search` does not start. The release notes say the app needs to run in mode `production`, and that the Deployment itself is correct.

Get the Deployment running **without changing it**.

<details>
<summary>Hint 1</summary>

`kubectl -n ts-search describe pod` names the object the kubelet is looking for.

</details>

<details>
<summary>Hint 2</summary>

Create the ConfigMap with the name and the key the Deployment expects.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-search describe pods | grep -A6 Events

kubectl -n ts-search create configmap indexer-settings --from-literal=mode=production
kubectl -n ts-search rollout status deployment/indexer --timeout=150s
```

No restart is needed. The kubelet retries and starts the container as soon as the ConfigMap exists.

</details>
