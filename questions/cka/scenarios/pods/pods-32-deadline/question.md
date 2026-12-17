# A Pod with a time limit

Create Pod `bounded` in `pods-32` (image `busybox:1.36`, `sleep infinity`) which Kubernetes terminates after it has been active for `3600` seconds.

<details>
<summary>Hint</summary>

A field directly under `spec`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pods-32 run bounded --image=busybox:1.36 --overrides='{"spec":{"activeDeadlineSeconds":3600}}' --command -- sleep infinity
```

</details>
