# Three faults in one Deployment

Deployment `front` and Service `front` in Namespace `hardtasks-27` should serve nginx. There are **three** separate problems. Find and fix them all. The image to use is `nginx:1.27-alpine`, and the ConfigMap it needs may contain anything.

<details>
<summary>Hint</summary>

Image, then events, then the endpoints of the Service.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n hardtasks-27"
$n create configmap front-conf --from-literal=MODE=prod
$n set image deployment front web=nginx:1.27-alpine
$n set selector service front app=front
$n rollout status deployment front --timeout=180s
```

</details>
