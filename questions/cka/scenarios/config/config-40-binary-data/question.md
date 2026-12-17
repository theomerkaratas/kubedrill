# A file that is not text

Create ConfigMap `assets` in `config-40` from the binary file `/course/config/40/logo.bin`, key `logo.bin`.

<details>
<summary>Hint</summary>

`--from-file`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n config-40 create configmap assets --from-file=/course/config/40/logo.bin
```

</details>
