# A password as an environment variable

Secret `db` exists in Namespace `cf07`. Create a Pod `app`, image `busybox:1.36`, command `sleep 1d`, with its key `password` available as environment variable `DB_PASSWORD`.

<details>
<summary>Hint 1</summary>

`env[].valueFrom.secretKeyRef`

</details>

<details>
<summary>Hint 2</summary>

It needs the Secret name and the key.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: cf07}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      env:
        - name: DB_PASSWORD
          valueFrom: {secretKeyRef: {name: db, key: password}}
EOF
kubectl -n cf07 wait --for=condition=Ready pod/app --timeout=180s
```

Inside the container the value is already decoded. base64 only exists in the API object.

</details>
