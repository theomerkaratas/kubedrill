# Fix a failing deployment pipeline

The pipeline for application `search-api` fails at `kubectl apply -k /course/k8/overlays/qa`.

1. Find and fix all errors in `/course/k8/overlays/qa/kustomization.yaml`. There are three
2. Deploy the overlay. It should create Deployment `qa-search-api` with image `nginx:1.27-alpine` in Namespace `k-qa`

<details>
<summary>Hint 1</summary>

Let Kustomize find the errors for you. Fix one, render again, repeat.

</details>

<details>
<summary>Hint 2</summary>

Run `kubectl kustomize .` Check the relative path to the base, the capitalisation of field names, and the field names under `images`.

</details>

<details>
<summary>Show solution</summary>

Let Kustomize tell you what is wrong, fix one error, and run it again:

```bash
cd /course/k8/overlays/qa
kubectl kustomize . || true
cat kustomization.yaml
ls ../../base
```

The three errors:

1. The path to the base is `../base`, but it must be `../../base`
2. `nameprefix` must be written `namePrefix`
3. Under `images`, the field is called `newTag`, not `tag`

```bash
sed -i -e 's|- \.\./base|- ../../base|' -e 's|nameprefix:|namePrefix:|' -e 's|    tag:|    newTag:|' kustomization.yaml

kubectl kustomize .
kubectl apply -k .
```

</details>
