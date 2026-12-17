# HPA points at nothing

HPA `mailer` in Namespace `ux-mail` never does anything. Its events say that its target can't be found. Fix the HPA so that it scales Deployment `mailer`.

<details>
<summary>Hint</summary>

`kubectl describe hpa`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ux-mail patch hpa mailer --type=merge -p '{"spec":{"scaleTargetRef":{"name":"mailer"}}}'
```

</details>
