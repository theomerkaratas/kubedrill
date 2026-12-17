# Drill: Read an object with curl (4/5)

Credentials are ready: `/course/drapi19/admin.crt` and `/course/drapi19/admin.key`, the CA is `/etc/kubernetes/pki/ca.crt`, the API server is `https://127.0.0.1:6443`. Using **curl**, get the ConfigMap `fruits` from Namespace `drapi19` and save the JSON response to `/course/drapi19/out.json`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt --cert /course/drapi19/admin.crt --key /course/drapi19/admin.key https://127.0.0.1:6443/api/v1/namespaces/drapi19/configmaps/fruits > /course/drapi19/out.json
```

Try the next repetition without looking at the solution.

</details>
