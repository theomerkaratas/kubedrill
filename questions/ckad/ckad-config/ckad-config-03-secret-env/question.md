# Pass credentials from a Secret

In Namespace `ckad-secret-env`:

1. Create a Secret `db-creds` with `username=app` and `password=S3cret!`.
2. Create a Pod `db-client` (`busybox:1.36`, command `sleep 3600`) with the environment variable `DB_USER` from the key `username` and `DB_PASS` from the key `password`.

<details>
<summary>Hint 1</summary>

Put the password in single quotes in the shell: `'S3cret!'`. The `!` is special in some shells.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-secret-env create secret generic db-creds --from-literal=username=app --from-literal=password='S3cret!'
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: db-client
  namespace: ckad-secret-env
spec:
  containers:
    - name: client
      image: busybox:1.36
      command: ["sleep", "3600"]
      env:
        - name: DB_USER
          valueFrom:
            secretKeyRef:
              name: db-creds
              key: username
        - name: DB_PASS
          valueFrom:
            secretKeyRef:
              name: db-creds
              key: password
YAML
```

</details>
