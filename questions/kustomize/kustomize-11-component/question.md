# A feature for one environment

Application `portal-api` has a base and two overlays in `/course/k11`. The developers want to switch debug logging on and off per environment, without copying the same patch into several overlays.

1. Create a Kustomize **Component** in `/course/k11/components/debug` which adds the environment variable `LOG_LEVEL=debug` to container `nginx` of Deployment `portal-api`
2. Enable the Component in the `dev` overlay only
3. Deploy both overlays: `dev` goes to Namespace `k-portal-dev`, `prod` to `k-portal-prod`. Both are already configured

<details>
<summary>Hint 1</summary>

A Component looks like a kustomization with a different `kind`, and it is included under its own field.

</details>

<details>
<summary>Hint 2</summary>

`apiVersion: kustomize.config.k8s.io/v1alpha1`, `kind: Component` with a patch inside. Include it in the dev overlay under `components:`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k11
mkdir -p components/debug
cat > components/debug/kustomization.yaml <<EOF
apiVersion: kustomize.config.k8s.io/v1alpha1
kind: Component
patches:
  - path: env.yaml
EOF
cat > components/debug/env.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: portal-api
spec:
  template:
    spec:
      containers:
        - name: nginx
          env:
            - name: LOG_LEVEL
              value: debug
EOF

cat >> overlays/dev/kustomization.yaml <<EOF
components:
  - ../../components/debug
EOF

kubectl apply -k overlays/dev
kubectl apply -k overlays/prod
```

A base is included under `resources`. A Component has `kind: Component`, is included under `components`, and can patch resources which the including kustomization already has.

</details>
