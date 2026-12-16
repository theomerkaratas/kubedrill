# Prefix imported variables

ConfigMap `database` in Namespace `cf12` has keys `HOST` and `PORT`. Create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) that gets them as `DB_HOST` and `DB_PORT`, using `envFrom`.

<details>
<summary>Hint 1</summary>

`prefix` sits next to `configMapRef`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: cf12}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      envFrom:
        - prefix: DB_
          configMapRef: {name: database}
EOF
kubectl -n cf12 wait --for=condition=Ready pod --all --timeout=180s
```

Prefixes keep two ConfigMaps with the same key names from overwriting each other.

</details>
