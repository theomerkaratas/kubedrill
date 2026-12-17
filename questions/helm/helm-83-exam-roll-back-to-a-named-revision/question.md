# Roll back to a named revision

Release `indexer` in Namespace `hx-search` has been changed several times. The last change broke it. Roll it back to the newest revision in which `message` was `stable`.

<details>
<summary>Hint</summary>

`helm history`, then `helm get values --revision N`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm history indexer -n hx-search
helm rollback indexer 2 -n hx-search
```

</details>
