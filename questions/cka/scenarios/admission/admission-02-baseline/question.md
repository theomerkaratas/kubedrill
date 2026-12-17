# Refuse privileged Pods

Configure Namespace `ad02` so that Kubernetes **refuses** Pods that violate the `baseline` level.

<details>
<summary>Hint 1</summary>

`kubectl label namespace`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace ad02 pod-security.kubernetes.io/enforce=baseline
```

Try `kubectl -n ad02 run bad --image=nginx --privileged` and read the answer.

</details>
