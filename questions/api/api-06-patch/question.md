# Change an object with PATCH

ConfigMap `theme` in Namespace `api06` has `color: red` and `font: mono`. Using curl, change `color` to `green` and leave `font` alone.

A token for this scenario is waiting in `/course/api06/token`. Start with:

```bash
TOKEN=$(cat /course/api06/token)
```

<details>
<summary>Hint 1</summary>

`-X PATCH` against the URL of the object itself.

</details>

<details>
<summary>Hint 2</summary>

`-H "Content-Type: application/merge-patch+json"`

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api06/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/merge-patch+json" -X PATCH $API/api/v1/namespaces/api06/configmaps/theme -d '{"data":{"color":"green"}}'
```

With `Content-Type: application/json` the server would have answered `415`, because it would not know how to merge.

</details>
