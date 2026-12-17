# Decode a Secret value

Write the decoded value of the key `license` from Secret `vendor` in Namespace `cx-legacy` into `/course/config-32/license`.

<details>
<summary>Hint</summary>

`-o jsonpath` and `base64 -d`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cx-legacy get secret vendor -o jsonpath='{.data.license}' | base64 -d > /course/config-32/license
```

</details>
