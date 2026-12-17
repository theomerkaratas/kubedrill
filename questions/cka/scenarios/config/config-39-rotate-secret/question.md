# Rotate a password

The password in Secret `db` in `config-39` leaked. Change it to `n3w-pass-19` and make sure the running Pod of Deployment `backend` uses the new one.

<details>
<summary>Hint</summary>

`stringData` saves you the base64.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n config-39 patch secret db -p '{"stringData":{"password":"n3w-pass-19"}}'
kubectl -n config-39 rollout restart deploy backend
kubectl -n config-39 rollout status deploy backend --timeout=180s
```

</details>
