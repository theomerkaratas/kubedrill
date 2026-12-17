# Drill: Read an object with curl (3/5)

Credentials are ready: `/course/drapi18/admin.crt` and `/course/drapi18/admin.key`, the CA is `/etc/kubernetes/pki/ca.crt`, the API server is `https://127.0.0.1:6443`. Using **curl**, get the ConfigMap `teams` from Namespace `drapi18` and save the JSON response to `/course/drapi18/out.json`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt --cert /course/drapi18/admin.crt --key /course/drapi18/admin.key https://127.0.0.1:6443/api/v1/namespaces/drapi18/configmaps/teams > /course/drapi18/out.json
```

Try the next repetition without looking at the solution.

</details>
