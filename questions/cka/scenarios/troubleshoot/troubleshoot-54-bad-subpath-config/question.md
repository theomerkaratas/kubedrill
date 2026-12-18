# Pod in CreateContainerConfigError

Pod `mailer` in `troubleshoot-54` is in `CreateContainerConfigError`. The ConfigMap is correct. Fix the Pod.

<details>
<summary>Hint</summary>

Compare the `key:` in the Pod with the keys of the ConfigMap. Recreate the Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-54 get pod mailer -o yaml | sed 's/key: smtp_hots/key: smtp_host/' | kubectl replace --force -f -
kubectl -n troubleshoot-54 wait --for=condition=Ready pod/mailer --timeout=180s
```

</details>
