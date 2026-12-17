# A variable made of variables

Create Pod `url` in `config-44` (image `nginx:1.27-alpine`) with `HOST` taken from key `host` of ConfigMap `target`, and `ENDPOINT` set to `https://$(HOST):8443` so that Kubernetes expands it.

<details>
<summary>Hint</summary>

Order matters. In a shell heredoc, escape the dollar sign.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: url, namespace: config-44}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: nginx:1.27-alpine
      env:
        - name: HOST
          valueFrom: {configMapKeyRef: {name: target, key: host}}
        - name: ENDPOINT
          value: "https://\$(HOST):8443"
YAML
kubectl -n config-44 wait --for=condition=Ready pod/url --timeout=180s
```

</details>
