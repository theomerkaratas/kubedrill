# Replace the entrypoint

Create a Pod `app` in Namespace `pd01` with image `busybox:1.36` that runs `sleep 4800`, with the whole thing set as `command`.

<details>
<summary>Hint 1</summary>

`kubectl run app --image=busybox:1.36 --command -- sleep 4800`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pd01 run app --image=busybox:1.36 --command -- sleep 4800
```

Without `--command`, kubectl would have put the words into `args`.

</details>
