# Who landed where?

Write the **name of the node** that Pod `mystery` in Namespace `sc15` runs on into `/course/sc15/node.txt`.

<details>
<summary>Hint 1</summary>

`-o wide`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sc15 get pod mystery -o jsonpath='{.spec.nodeName}' > /course/sc15/node.txt
```

The scheduler's whole job is to fill in that one field, `spec.nodeName`.

</details>
