# Publish a landing page

In `/course/k15` there is a Deployment `landing` and the HTML page it should serve, `index.html`. The Deployment already mounts a ConfigMap called `landing-page`, but nobody has created that ConfigMap.

1. Extend `/course/k15/kustomization.yaml` so that Kustomize generates ConfigMap `landing-page` **from the file** `index.html`
2. Keep the hash suffix, so that a change of the page rolls out new Pods
3. Deploy everything into the existing Namespace `k-landing` and make sure the Pod is running

<details>
<summary>Hint 1</summary>

Generators can read from files as well as from literals.

</details>

<details>
<summary>Hint 2</summary>

`configMapGenerator` with `name: landing-page` and `files: [index.html]`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k15
cat kustomization.yaml
cat >> kustomization.yaml <<EOF
configMapGenerator:
  - name: landing-page
    files:
      - index.html
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-landing rollout status deployment/landing
kubectl -n k-landing exec deploy/landing -- cat /usr/share/nginx/html/index.html
```

The Deployment refers to `landing-page`. Kustomize creates `landing-page-<hash>` and rewrites the reference in the volume for you, as long as both are part of the same kustomization.

</details>
