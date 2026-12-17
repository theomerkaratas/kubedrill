# Schedule a Pod by hand

Pod `orphan` in Namespace `sc04` is `Pending`, because it asks for a scheduler called `nobody`, which doesn't exist. The manifest is in `/course/sc04/pod.yaml`.

Get the Pod running on `cka-worker` **without changing `schedulerName`**.

<details>
<summary>Hint 1</summary>

Which field would the scheduler have filled in?

</details>

<details>
<summary>Hint 2</summary>

Add `nodeName: cka-worker` to the manifest and re-create the Pod with `kubectl replace --force -f`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc04
sed -i '/schedulerName/a\  nodeName: cka-worker' pod.yaml
kubectl replace --force -f pod.yaml
kubectl -n sc04 wait --for=condition=Ready pod/orphan --timeout=180s
```

`nodeName` bypasses scheduling completely. `schedulerName` no longer matters, because no scheduler is asked.

</details>
