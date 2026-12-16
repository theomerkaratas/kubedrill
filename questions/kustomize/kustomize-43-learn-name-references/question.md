# Renaming without breaking links

In `/course/k43` there is a working kustomization: a ConfigMap `settings` and a Deployment `web` which loads it with `envFrom`.

1. Add `namePrefix: blue-` to the kustomization. Don't touch any other file
2. **Predict** what `configMapRef.name` in the Deployment will say, then check with `kubectl kustomize`
3. Apply it
4. Write the ConfigMap name that the live Deployment refers to into `/course/k43/ref.txt`

<details>
<summary>Hint 1</summary>

Add one line to `kustomization.yaml`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n k43 get deploy blue-web -o jsonpath='{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}'`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k43
echo 'namePrefix: blue-' >> kustomization.yaml
kubectl kustomize .
kubectl apply -k .

kubectl -n k43 get deploy blue-web -o jsonpath='{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}' > ref.txt
```

You changed one line, and three things changed: both object names and the reference between them. `deployment.yaml` still says `settings` on disk.

</details>
