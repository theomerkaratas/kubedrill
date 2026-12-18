# Undo a mistaken upgrade

Release `paint` in Namespace `h44` was installed with message `blue` and then upgraded to `red`. Red was a mistake.

1. Look at the history. **Predict**: after rolling back to revision 1, what will the current revision number be?
2. Roll back to revision 1
3. Look at the history again, and write the current revision number into `/course/h44/revision.txt`

<details>
<summary>Hint 1</summary>

`helm history paint -n h44`

</details>

<details>
<summary>Hint 2</summary>

`helm rollback <release> <revision> -n <namespace>`

</details>

<details>
<summary>Show solution</summary>

```bash
helm history paint -n h44
helm rollback paint 1 -n h44
helm history paint -n h44

echo 3 > /course/h44/revision.txt
```

The current revision is 3, not 1. Its description says `Rollback to 1`. Helm copied revision 1 forward and kept revision 2 in the history.

</details>
