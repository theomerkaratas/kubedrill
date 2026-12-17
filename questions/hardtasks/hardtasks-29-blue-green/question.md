# Switch blue to green

Deployment `site-blue` and Service `site` run in Namespace `hardtasks-29`. Create Deployment `site-green` (image `nginx:1.27-alpine`, 2 replicas, Pods labelled `app=site-green`), wait until it is ready, then switch the Service to it and scale blue to `0`.

<details>
<summary>Hint</summary>

`kubectl create deployment` already labels Pods with `app=<name>`.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n hardtasks-29"
$n create deployment site-green --image=nginx:1.27-alpine --replicas=2
$n rollout status deployment site-green --timeout=180s
$n set selector service site app=site-green
$n scale deployment site-blue --replicas=0
```

</details>
