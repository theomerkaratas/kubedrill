# Undo a bad release

Someone rolled out a new version of Deployment `invoice-web` in Namespace `h-invoice`, and since then the new Pods don't come up.

1. Roll the Deployment back to the previous version
2. Write the image it uses after the rollback into `/course/sim-h/10/image.txt`
3. Scale it to `5` replicas

<details>
<summary>Hint</summary>

`kubectl rollout undo`

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n h-invoice"
$n rollout undo deployment invoice-web
$n get deployment invoice-web -o jsonpath='{.spec.template.spec.containers[0].image}' > /course/sim-h/10/image.txt
$n scale deployment invoice-web --replicas=5
$n rollout status deployment invoice-web --timeout=240s
```

</details>
