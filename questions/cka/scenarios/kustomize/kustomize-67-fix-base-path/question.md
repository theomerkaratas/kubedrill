# The overlay cannot find its base

The base is in `/course/kz67/app` and the overlay in `/course/kz67/envs/prod`. `kubectl apply -k /course/kz67/envs/prod` fails. Fix the overlay and apply it.

<details>
<summary>Hint 1</summary>

Count how many directories up the base is.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's#\.\./app#../../app#' /course/kz67/envs/prod/kustomization.yaml
kubectl apply -k /course/kz67/envs/prod
```

One `..` leads to `envs`. The second one leads to the directory that contains `app`.

</details>
