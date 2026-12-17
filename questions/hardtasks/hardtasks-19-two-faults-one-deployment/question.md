# Two reasons it will not start

Deployment `mailer` in Namespace `hard-mailer` does not come up. It reads its SMTP password from Secret `smtp`.

Get it running with image `busybox:1.36`, with the password available as environment variable `SMTP_PASSWORD`.

**Constraints**
- Do **not** modify or recreate Secret `smtp`
- Do **not** delete the Deployment

<details>
<summary>Hint</summary>

Fix what `describe` shows, then look again. Compare the key the Pod asks for with the keys the Secret has.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-mailer patch deploy mailer --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/image","value":"busybox:1.36"},{"op":"replace","path":"/spec/template/spec/containers/0/env/0/valueFrom/secretKeyRef/key","value":"smtp-password"}]'
```

</details>
