# Customize a base with Kustomize

The directory `/course/ckad/kustomize-overlay/base` holds a Deployment `app`. Create `/course/ckad/kustomize-overlay/overlay/kustomization.yaml` that uses the base and:

- puts everything into Namespace `ckad-kustomize-overlay`
- prefixes all names with `prod-`
- adds the label `env: prod`
- sets the replicas of `app` to 3

Apply the overlay.

<details>
<summary>Hint 1</summary>

`kubectl kustomize /course/ckad/kustomize-overlay/overlay` shows the result without applying it.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/ckad/kustomize-overlay/overlay
cat > /course/ckad/kustomize-overlay/overlay/kustomization.yaml <<'YAML'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
namespace: ckad-kustomize-overlay
namePrefix: prod-
resources:
  - ../base
labels:
  - pairs:
      env: prod
replicas:
  - name: app
    count: 3
YAML
kubectl apply -k /course/ckad/kustomize-overlay/overlay
```

</details>
