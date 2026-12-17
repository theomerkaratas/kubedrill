# ImagePullBackOff

Deployment `web` in Namespace `ts21` never becomes ready. It is supposed to run `nginx:1.27-alpine`. Fix it.

<details>
<summary>Hint 1</summary>

`kubectl -n ts21 describe pod -l app=web`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts21 set image deploy/web web=nginx:1.27-alpine
kubectl -n ts21 rollout status deploy/web --timeout=180s
```

The tag had a typo: `alpin`.

</details>
