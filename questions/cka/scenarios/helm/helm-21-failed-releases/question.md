# Clean up failed releases

Three teams tried out Helm yesterday, in the Namespaces `lab21-a`, `lab21-b` and `lab21-c`. Not every installation worked.

1. Find all Releases in these Namespaces which are in status `failed`
2. Write them to `/course/21/failed.txt`, one per line in the format `namespace/release`
3. Uninstall the failed Releases. Do not touch the healthy ones

<details>
<summary>Hint 1</summary>

`helm list` can filter Releases by their status.

</details>

<details>
<summary>Hint 2</summary>

`helm list -A --failed`, then `helm uninstall <release> -n <ns>` for each one.

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -A
helm list -A --failed

cat > /course/21/failed.txt <<EOF
lab21-a/search
lab21-c/exporter
EOF

helm uninstall search -n lab21-a
helm uninstall exporter -n lab21-c
helm list -A
```

`helm list` can filter by state with `--failed`, `--deployed`, `--pending` and `--uninstalled`.

</details>
