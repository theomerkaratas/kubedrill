# Drill: Delete an object with curl (1/5)

Credentials are ready: `/course/drapi21/admin.crt` and `/course/drapi21/admin.key`, the CA is `/etc/kubernetes/pki/ca.crt`, the API server is `https://127.0.0.1:6443`. Using **curl**, delete the ConfigMap `old` in Namespace `drapi21`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt --cert /course/drapi21/admin.crt --key /course/drapi21/admin.key -X DELETE https://127.0.0.1:6443/api/v1/namespaces/drapi21/configmaps/old
```

Try the next repetition without looking at the solution.

</details>
