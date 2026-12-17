# Why is it failing, in one file

Pod `banner` in Namespace `mx-images` doesn't start. Save the **Warning** events of that Pod, and only of that Pod, to `/course/monitoring-31/warnings`.

<details>
<summary>Hint</summary>

`kubectl get events --field-selector` takes several fields, comma separated.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mx-images get events --field-selector involvedObject.name=banner,type=Warning > /course/monitoring-31/warnings
```

</details>
