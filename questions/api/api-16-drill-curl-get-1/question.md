# Drill: Read an object with curl (1/5)

Credentials are ready: `/course/drapi16/admin.crt` and `/course/drapi16/admin.key`, the CA is `/etc/kubernetes/pki/ca.crt`, the API server is `https://127.0.0.1:6443`. Using **curl**, get the ConfigMap `colors` from Namespace `drapi16` and save the JSON response to `/course/drapi16/out.json`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt --cert /course/drapi16/admin.crt --key /course/drapi16/admin.key https://127.0.0.1:6443/api/v1/namespaces/drapi16/configmaps/colors > /course/drapi16/out.json
```

Try the next repetition without looking at the solution.

</details>
