# Pause a rollout for two changes

Deployment `api` in Namespace `wx-api` needs a new image `nginx:1.28-alpine` **and** the environment variable `MODE=prod`. Both must be released as a **single** new revision (revision 2).

<details>
<summary>Hint</summary>

`kubectl rollout pause`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wx-api rollout pause deploy api
kubectl -n wx-api set image deploy api nginx=nginx:1.28-alpine
kubectl -n wx-api set env deploy api MODE=prod
kubectl -n wx-api rollout resume deploy api
kubectl -n wx-api rollout status deploy api --timeout=180s
```

</details>
