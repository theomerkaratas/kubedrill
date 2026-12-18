# The front is down

Deployment `front` and Service `front` in Namespace `hardtasks-27` should serve nginx. Find and fix everything that prevents it. The image to use is `nginx:1.27-alpine`, and any ConfigMap it needs may contain anything.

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
