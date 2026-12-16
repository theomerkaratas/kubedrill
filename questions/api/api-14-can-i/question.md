# kubectl auth can-i, with curl

Using curl and the token, ask the API server whether you may `delete` `pods` in Namespace `api14`. Save the response to `/course/api14/review.json`.

A token for this scenario is in `/course/api14/token`. The API server is at `https://127.0.0.1:6443`, its CA at `/etc/kubernetes/pki/ca.crt`.

<details>
<summary>Hint 1</summary>

Body: `{"apiVersion":"authorization.k8s.io/v1","kind":"SelfSubjectAccessReview","spec":{"resourceAttributes":{"namespace":"api14","verb":"delete","resource":"pods"}}}`

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api14/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -X POST $API/apis/authorization.k8s.io/v1/selfsubjectaccessreviews -d '{"apiVersion":"authorization.k8s.io/v1","kind":"SelfSubjectAccessReview","spec":{"resourceAttributes":{"namespace":"api14","verb":"delete","resource":"pods"}}}' > /course/api14/review.json
```

Look for `"allowed": true` in the status.

</details>
