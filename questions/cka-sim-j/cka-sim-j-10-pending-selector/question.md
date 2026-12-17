# A Pod that fits on no node

Pod `report-runner` in Namespace `j-report` is stuck in `Pending`. Look into it and fix it, so that the Pod is running and stable. Do not change the labels of any node.

<details>
<summary>Hint</summary>

`kubectl describe pod` shows the message of the scheduler. Compare the Pod spec with `kubectl get nodes --show-labels`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n j-report get pod report-runner -o yaml | sed '/disk-class: ultrafast/d; s/nodeSelector:/nodeSelector: {}/' | kubectl replace --force -f -
kubectl -n j-report wait --for=condition=Ready pod/report-runner --timeout=180s
```

</details>
