# Find the Pods that are not running

Namespace `mo07` has several Pods. Use a **field selector** to find the one that is `Pending`, and write its name into `/course/mo07/pending.txt`.

<details>
<summary>Hint 1</summary>

The field is `status.phase`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n mo07 get pods --field-selector=status.phase=Pending -o name`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo07 get pods --field-selector=status.phase=Pending -o jsonpath='{.items[0].metadata.name}' > /course/mo07/pending.txt
```

In a Namespace with 200 Pods this is the difference between one second and five minutes.

</details>
