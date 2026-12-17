# Log in with a certificate, and meet a 403

Nodes are cluster-wide, and the token in `/course/api10/token` is only allowed things in Namespace `api10`.

1. Request `/api/v1/nodes` with the token, and write **only the HTTP status code** into `/course/api10/code.txt`
2. Request the same path as admin, with the client certificate and key from `/etc/kubernetes/admin.conf`, and save the response to `/course/api10/nodes.json`

<details>
<summary>Hint 1</summary>

The status code alone: `curl -s -o /dev/null -w '%{http_code}' ...`

</details>

<details>
<summary>Hint 2</summary>

The certificate: `grep client-certificate-data /etc/kubernetes/admin.conf | awk '{print $2}' | base64 -d > admin.crt`, and the same with `client-key-data`.

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api10/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s -o /dev/null -w '%{http_code}' --cacert $CA -H "Authorization: Bearer $TOKEN" $API/api/v1/nodes > /course/api10/code.txt

cd /course/api10
grep client-certificate-data /etc/kubernetes/admin.conf | awk '{print $2}' | base64 -d > admin.crt
grep client-key-data /etc/kubernetes/admin.conf | awk '{print $2}' | base64 -d > admin.key
curl -s --cacert $CA --cert admin.crt --key admin.key $API/api/v1/nodes > nodes.json
```

The token got `403`: valid login, missing permission. The certificate identifies you as cluster admin, so the same URL works.

</details>
