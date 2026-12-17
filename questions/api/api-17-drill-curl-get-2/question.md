# Drill: Read an object with curl (2/5)

Credentials are ready: `/course/drapi17/admin.crt` and `/course/drapi17/admin.key`, the CA is `/etc/kubernetes/pki/ca.crt`, the API server is `https://127.0.0.1:6443`. Using **curl**, get the ConfigMap `cities` from Namespace `drapi17` and save the JSON response to `/course/drapi17/out.json`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt --cert /course/drapi17/admin.crt --key /course/drapi17/admin.key https://127.0.0.1:6443/api/v1/namespaces/drapi17/configmaps/cities > /course/drapi17/out.json
```

Try the next repetition without looking at the solution.

</details>
