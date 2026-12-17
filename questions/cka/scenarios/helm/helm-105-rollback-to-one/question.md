# Back to revision 1

Release `portal` in Namespace `helm-105` has been upgraded twice. Both upgrades were mistakes. Bring it back to the state of revision `1`.

<details>
<summary>Hint</summary>

`helm history`, `helm rollback`

</details>

<details>
<summary>Show solution</summary>

```bash
helm rollback portal 1 -n helm-105
```

</details>
