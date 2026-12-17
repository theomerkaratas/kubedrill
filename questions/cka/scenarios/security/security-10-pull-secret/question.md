# Pull from a private registry

In Namespace `se10` create a docker-registry Secret `regcred` for server `registry.example.com`, user `puller`, password `practice-only`. Then create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) that uses it for pulling.

<details>
<summary>Hint 1</summary>

Both commands are sketched in the lesson.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n se10 create secret docker-registry regcred --docker-server=registry.example.com --docker-username=puller --docker-password=practice-only
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se10}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
  imagePullSecrets: [{name: regcred}]
EOF
```

The Secret must be in the same Namespace as the Pod.

</details>
