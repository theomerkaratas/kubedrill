# Hand over one context only

You work on the file `/course/kc10/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc10/config`.

Create `/course/kc10/staging.conf`, containing **only** context `staging`, with certificates embedded.

<details>
<summary>Hint 1</summary>

`--minify --flatten --context=staging`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl --kubeconfig /course/kc10/config config view --minify --flatten --context=staging > /course/kc10/staging.conf
```

Without `--flatten` the certificate data would be redacted and the file would not work.

</details>
