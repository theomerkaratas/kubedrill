# One command for the whole platform

Teams own their applications separately: `/course/k19/frontend` and `/course/k19/backend` each contain a working kustomization. Operations wants to deploy both with a single command.

Create `/course/k19/platform/kustomization.yaml` so that `kubectl apply -k /course/k19/platform` does all of the following:

1. Creates Namespace `k-platform` (put the Namespace manifest into the `platform` directory)
2. Deploys both applications into that Namespace
3. Adds the suffix `-v2` to the names of the Deployments and Services
4. Adds the annotation `owner: team-nova` to the resources

Do not modify the two application directories. Deploy the platform.

<details>
<summary>Hint 1</summary>

`resources` can contain other kustomization directories, not just files.

</details>

<details>
<summary>Hint 2</summary>

List `namespace.yaml`, `../frontend` and `../backend` under `resources`, and add `namespace`, `nameSuffix` and `commonAnnotations`.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/k19/platform && cd /course/k19/platform
cat > namespace.yaml <<EOF
apiVersion: v1
kind: Namespace
metadata:
  name: k-platform
EOF
cat > kustomization.yaml <<EOF
namespace: k-platform
nameSuffix: -v2
commonAnnotations:
  owner: team-nova
resources:
  - namespace.yaml
  - ../frontend
  - ../backend
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-platform get deploy,svc
```

A kustomization can list other kustomization directories under `resources`, and its own settings apply to everything they produce. Kustomize does not add prefixes or suffixes to a Namespace, and it applies the Namespace before the resources inside it.

</details>
