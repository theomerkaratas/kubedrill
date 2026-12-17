# Let Kubernetes tell you what happened

Pod `reports` in Namespace `mo04` has been stuck since it was created.

Find out **the name of the object it is waiting for**, and write that name into `/course/mo04/missing.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n mo04 logs reports` will not help. Why?

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n mo04 describe pod reports`, look at the events.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo04 describe pod reports
echo reports-config > /course/mo04/missing.txt
```

The event says `configmap "reports-config" not found`. No amount of log reading would have found that.

</details>
