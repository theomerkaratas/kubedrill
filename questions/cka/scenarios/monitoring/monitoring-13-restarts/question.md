# How often did it restart?

Pod `app` in Namespace `mo13` crashed a few times and is stable now. Write its **restart count** into `/course/mo13/restarts.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n mo13 get pod app`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo13 get pod app -o jsonpath='{.status.containerStatuses[0].restartCount}' > /course/mo13/restarts.txt
```

A Pod that is Running with many restarts is not a healthy Pod. It is just between two crashes.

</details>
