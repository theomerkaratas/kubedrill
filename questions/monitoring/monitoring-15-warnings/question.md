# Only the warnings

Something in Namespace `mo15` cannot start. Save **only the Warning events** of the Namespace to `/course/mo15/warnings.txt`.

<details>
<summary>Hint 1</summary>

`--field-selector type=Warning`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo15 get events --field-selector type=Warning > /course/mo15/warnings.txt
```

Events are kept for about an hour. If the problem is older, they are gone.

</details>
