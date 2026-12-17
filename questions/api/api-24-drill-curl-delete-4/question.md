# Drill: Delete an object with curl (4/5)

Credentials are ready: `/course/drapi24/admin.crt` and `/course/drapi24/admin.key`, the CA is `/etc/kubernetes/pki/ca.crt`, the API server is `https://127.0.0.1:6443`. Using **curl**, delete the Service `legacy` in Namespace `drapi24`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt --cert /course/drapi24/admin.crt --key /course/drapi24/admin.key -X DELETE https://127.0.0.1:6443/api/v1/namespaces/drapi24/services/legacy
```

Try the next repetition without looking at the solution.

</details>
