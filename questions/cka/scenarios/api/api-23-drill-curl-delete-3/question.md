# Drill: Delete an object with curl (3/5)

Credentials are ready: `/course/drapi23/admin.crt` and `/course/drapi23/admin.key`, the CA is `/etc/kubernetes/pki/ca.crt`, the API server is `https://127.0.0.1:6443`. Using **curl**, delete the ServiceAccount `ghost` in Namespace `drapi23`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt --cert /course/drapi23/admin.crt --key /course/drapi23/admin.key -X DELETE https://127.0.0.1:6443/api/v1/namespaces/drapi23/serviceaccounts/ghost
```

Try the next repetition without looking at the solution.

</details>
