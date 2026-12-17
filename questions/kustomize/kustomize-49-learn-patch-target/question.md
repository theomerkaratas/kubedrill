# Which name does a patch use?

The overlay in `/course/k49/overlays/prod` should deploy `prod-web` with 3 replicas into Namespace `k49`. It doesn't build.

1. Run `kubectl kustomize /course/k49/overlays/prod` and read the error
2. Fix the overlay. Keep the prefix and keep the patch
3. Apply it

<details>
<summary>Hint 1</summary>

The error says which object it could not find.

</details>

<details>
<summary>Hint 2</summary>

Look at `metadata.name` in `patch.yaml`. Is that the name before or after the prefix?

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k49/overlays/prod
kubectl kustomize . || echo "it does not build yet"
sed -i 's/name: prod-web/name: web/' patch.yaml
kubectl apply -k .
```

The patch asked for `prod-web`, but at the moment patches are applied that object doesn't exist yet. It is still `web`, and gets its prefix afterwards.

</details>
