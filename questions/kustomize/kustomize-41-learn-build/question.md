# What Kustomize actually does

In `/course/k41` there are two ordinary manifests, and nothing else.

1. Create `/course/k41/kustomization.yaml` which lists both files, and sets the Namespace to `k41`
2. **Without deploying anything**, save what Kustomize produces to `/course/k41/out.yaml`
3. Read `out.yaml`. Where did `namespace: k41` appear, although neither of your files contains it?

Do not apply it.

<details>
<summary>Hint 1</summary>

A kustomization needs `resources:` with the two file names, and `namespace:`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl kustomize /course/k41 > /course/k41/out.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k41
cat > kustomization.yaml <<EOF
namespace: k41
resources:
  - deployment.yaml
  - service.yaml
EOF

kubectl kustomize . > out.yaml
cat out.yaml
```

Kustomize added `namespace: k41` to both objects in the output. `deployment.yaml` and `service.yaml` on disk are exactly as before, and the cluster is still empty, because `kubectl kustomize` only prints.

</details>
