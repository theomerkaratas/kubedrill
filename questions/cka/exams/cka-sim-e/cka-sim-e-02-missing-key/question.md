# A container that cannot be created

Deployment `notifier` in Namespace `e-notify` shows `CreateContainerConfigError`. The application needs the variable `SMTP_HOST`, and the mail team says the value is `mail.internal`.

Fix it **without changing the Deployment**.

<details>
<summary>Hint</summary>

`kubectl describe pod` names exactly what is missing.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n e-notify patch configmap notifier-config -p '{"data":{"SMTP_HOST":"mail.internal"}}'
kubectl -n e-notify rollout status deployment notifier --timeout=180s
```

</details>
