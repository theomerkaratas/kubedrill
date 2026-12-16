# Page through a list

Namespace `api13` has many ConfigMaps. Using curl, request only the **first 2** and save the response to `/course/api13/page.json`.

A token for this scenario is in `/course/api13/token`. The API server is at `https://127.0.0.1:6443`, its CA at `/etc/kubernetes/pki/ca.crt`.

<details>
<summary>Hint 1</summary>

Add `?limit=2` to the URL, and quote the URL.

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api13/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" "$API/api/v1/namespaces/api13/configmaps?limit=2" > /course/api13/page.json
```

The `continue` value in the response is what kubectl sends back to get the next page.

</details>
