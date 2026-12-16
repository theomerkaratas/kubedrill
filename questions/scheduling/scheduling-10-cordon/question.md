# Close a node for new Pods

Pod `app` in Namespace `sc10` is running on `cka-worker`.

1. Cordon `cka-worker`
2. Check: is Pod `app` still running?
3. Create another Pod `late` in `sc10`, image `busybox:1.36`, command `sleep 1d`, and look at its status

Leave the node cordoned and click Check. (It is reopened automatically when you prepare another scenario.)

<details>
<summary>Hint 1</summary>

`kubectl cordon cka-worker`

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n sc10 describe pod late` tells you why it is Pending.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl cordon cka-worker
kubectl -n sc10 run late --image=busybox:1.36 -- sleep 1d
sleep 5
kubectl -n sc10 get pods -o wide
```

`app` keeps running and `late` is `Pending`. Cordon only affects scheduling decisions, and `app` was scheduled long ago.

</details>
