# Missing key in a ConfigMap

Deployment `mailer` in Namespace `tx-mailer` doesn't start. The correct value for the missing setting is `smtp.internal`. Fix it **without changing the Deployment**.

<details>
<summary>Hint</summary>

`kubectl describe pod` names the ConfigMap and the key.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-mailer patch cm mailer-config -p '{"data":{"SMTP_HOST":"smtp.internal"}}'
kubectl -n tx-mailer delete pod -l app=mailer
kubectl -n tx-mailer rollout status deploy mailer --timeout=150s
```

</details>
