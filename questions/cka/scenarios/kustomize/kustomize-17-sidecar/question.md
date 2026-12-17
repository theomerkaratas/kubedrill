# Add a sidecar in production

Application `audit-app` is running in Namespace `k-audit` from `/course/k17/overlays/prod`. Compliance requires an agent next to it, but only in production.

1. Using a strategic merge patch in the overlay, add a second container to the Deployment with name `log-agent`, image `busybox:1.36` and command `sleep 1d`
2. The existing container `nginx` must not change
3. Apply the change and make sure both containers are running

<details>
<summary>Hint 1</summary>

In a strategic merge patch, list items under `containers` are matched by their `name`. Think about what happens with a name that doesn't exist yet.

</details>

<details>
<summary>Hint 2</summary>

A patch file with the Deployment's name and only the new container under `spec.template.spec.containers`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k17/overlays/prod
cat > sidecar.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: audit-app
spec:
  template:
    spec:
      containers:
        - name: log-agent
          image: busybox:1.36
          command: ["sleep", "1d"]
EOF
cat >> kustomization.yaml <<EOF
patches:
  - path: sidecar.yaml
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-audit rollout status deployment/audit-app
kubectl -n k-audit get pods
```

In a strategic merge patch, the items of `containers` are merged by their `name`. A name which does not exist yet is added, so there is no need to repeat the `nginx` container. A JSON patch with `op: replace` on the list would have removed it.

</details>
