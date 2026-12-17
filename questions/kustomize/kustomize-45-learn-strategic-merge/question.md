# How a patch merges into a list

In `/course/k45` there is a Deployment whose container `web` already has one env var, `LANG=en`. It is deployed in Namespace `k45`.

1. Add a file `patch.yaml` which gives container `web` a second env var `TZ` with value `UTC`. **Do not repeat `LANG` in the patch**
2. Reference it from the kustomization under `patches`
3. Predict whether `LANG` will survive, check with `kubectl kustomize`, then apply

<details>
<summary>Hint 1</summary>

The patch needs `apiVersion`, `kind`, `metadata.name`, and then the path down to the container, identified by `name: web`.

</details>

<details>
<summary>Hint 2</summary>

In the kustomization: `patches: [{path: patch.yaml}]`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k45
cat > patch.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  template:
    spec:
      containers:
        - name: web
          env:
            - name: TZ
              value: UTC
EOF
printf 'patches:\n  - path: patch.yaml\n' >> kustomization.yaml

kubectl kustomize .
kubectl apply -k .
```

The output has one container with both variables. `name: web` matched the existing container, and `TZ` was a new name in the `env` list, so it was added next to `LANG`. A typo like `name: wbe` would have added a second container instead.

</details>
