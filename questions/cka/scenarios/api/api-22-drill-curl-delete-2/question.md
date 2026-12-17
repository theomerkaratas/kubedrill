# Drill: Delete an object with curl (2/5)

Credentials are ready: `/course/drapi22/admin.crt` and `/course/drapi22/admin.key`, the CA is `/etc/kubernetes/pki/ca.crt`, the API server is `https://127.0.0.1:6443`. Using **curl**, delete the Secret `stale` in Namespace `drapi22`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt --cert /course/drapi22/admin.crt --key /course/drapi22/admin.key -X DELETE https://127.0.0.1:6443/api/v1/namespaces/drapi22/secrets/stale
```

Try the next repetition without looking at the solution.

</details>
