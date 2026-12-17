# Pods rejected by a LimitRange

Deployment `trainer` in Namespace `ml-batch` creates no Pods.

Get it running, giving the container the **largest memory limit the Namespace allows**.

**Constraints**
- Do **not** modify or delete any LimitRange

<details>
<summary>Hint</summary>

`kubectl describe limitrange -n ...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ml-batch set resources deploy trainer --requests=memory=64Mi --limits=memory=192Mi
```

</details>
