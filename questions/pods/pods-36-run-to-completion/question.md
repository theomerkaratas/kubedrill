# Run once, don't restart

Create Pod `migration` in `pods-36` (image `busybox:1.36`, command `echo migrated`) which ends up as `Succeeded` and is not restarted.

<details>
<summary>Hint</summary>

`kubectl run --restart=Never`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pods-36 run migration --image=busybox:1.36 --restart=Never --command -- echo migrated
```

</details>
