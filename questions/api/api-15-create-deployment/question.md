# Create a Deployment with curl

`/course/api15/deploy.json` contains a Deployment. Create it in Namespace `api15` **with curl**.

A token for this scenario is in `/course/api15/token`. The API server is at `https://127.0.0.1:6443`, its CA at `/etc/kubernetes/pki/ca.crt`.

<details>
<summary>Hint 1</summary>

POST to the list URL of Deployments.

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api15/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -X POST $API/apis/apps/v1/namespaces/api15/deployments --data-binary @/course/api15/deploy.json
```

kubectl does one more thing for you: it converts your YAML to this JSON first.

</details>
