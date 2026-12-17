# Credentials from an env file

In `/course/k22` there is a Deployment `mailer` which reads its environment from a Secret called `mail-creds`. The values are in the file `smtp.env`. The Secret does not exist.

1. Extend `/course/k22/kustomization.yaml` so that Kustomize generates Secret `mail-creds` **from the env file**. Each line of the file must become its own key
2. Keep the hash suffix
3. Deploy everything into the existing Namespace `k-mail` and make sure the Pod is running

<details>
<summary>Hint 1</summary>

There is a difference between turning a file into one key and turning each line of a file into a key.

</details>

<details>
<summary>Hint 2</summary>

`secretGenerator` with `envs: [smtp.env]` (not `files:`)

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k22
cat smtp.env
cat >> kustomization.yaml <<EOF
secretGenerator:
  - name: mail-creds
    envs:
      - smtp.env
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-mail rollout status deployment/mailer
```

`envs` creates one key per `KEY=value` line. `files` would create a single key called `smtp.env` which contains the whole file.

</details>
