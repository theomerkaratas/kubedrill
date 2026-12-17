# Delete by label expression

Namespace `ox-clean` has several Pods. Delete exactly those which have `env=test` **and** don't have the label `keep`.

<details>
<summary>Hint</summary>

Selectors support `!key`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ox-clean delete pods -l 'env=test,!keep'
```

</details>
