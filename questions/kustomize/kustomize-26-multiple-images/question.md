# Patch day

Deployment `inventory-api` in Namespace `k-inventory` has two containers. It is deployed from `/course/k26/overlays/prod`, and both images are outdated.

1. Update `nginx` to tag `1.27-alpine` and `busybox` to tag `1.36`
2. Do it in the overlay, without writing a patch and without modifying the base
3. Apply the change

<details>
<summary>Hint 1</summary>

`images` is a list. One thing to watch: what type YAML thinks `1.36` is.

</details>

<details>
<summary>Hint 2</summary>

Two entries under `images`, each with `name` and `newTag`. Put `"1.36"` in quotes.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k26/overlays/prod
kubectl kustomize . | grep image:

cat >> kustomization.yaml <<EOF
images:
  - name: nginx
    newTag: 1.27-alpine
  - name: busybox
    newTag: "1.36"
EOF

kubectl kustomize . | grep image:
kubectl apply -k .
```

`newTag` must be a string. `1.36` without quotes is a number in YAML, and Kustomize rejects it.

</details>
