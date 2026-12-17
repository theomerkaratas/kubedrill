# Create an object with POST

Create a ConfigMap `greeting` in Namespace `api05` with the key `message` set to `hello`, **using curl only**.

A token for this scenario is waiting in `/course/api05/token`. Start with:

```bash
TOKEN=$(cat /course/api05/token)
```

<details>
<summary>Hint 1</summary>

POST to `/api/v1/namespaces/api05/configmaps`, with `-H "Content-Type: application/json"`.

</details>

<details>
<summary>Hint 2</summary>

The body: `{"metadata":{"name":"greeting"},"data":{"message":"hello"}}`

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api05/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -X POST $API/api/v1/namespaces/api05/configmaps -d '{"metadata":{"name":"greeting"},"data":{"message":"hello"}}'
```

You POST to the collection, and the name is inside the body. A second run answers `409 AlreadyExists`.

</details>
