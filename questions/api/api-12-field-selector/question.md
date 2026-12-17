# Filter by a field with curl

Namespace `api12` has ConfigMaps `alpha-cfg` and `beta-cfg`. Using curl and a **field selector**, fetch a list containing only `beta-cfg`, and save it to `/course/api12/beta.json`.

A token for this scenario is in `/course/api12/token`. The API server is at `https://127.0.0.1:6443`, its CA at `/etc/kubernetes/pki/ca.crt`.

<details>
<summary>Hint 1</summary>

`curl -G --data-urlencode 'fieldSelector=metadata.name=beta-cfg'`

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api12/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" -G --data-urlencode 'fieldSelector=metadata.name=beta-cfg' $API/api/v1/namespaces/api12/configmaps > /course/api12/beta.json
```

The answer is still a list, `ConfigMapList`, just with one item.

</details>
