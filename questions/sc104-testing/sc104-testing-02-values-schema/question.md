# Fix values rejected by the schema

A colleague wrote `/course/sc104/testing/2/staging.yaml` for the chart in `/course/sc104/testing/2/hello`, but Helm rejects it. Correct the file, without touching the chart. They wanted two replicas and the message `staging`.

<details>
<summary>Hint</summary>

`helm lint /course/sc104/testing/2/hello -f /course/sc104/testing/2/staging.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
printf 'replicas: 2\nmessage: staging\n' > /course/sc104/testing/2/staging.yaml
helm lint /course/sc104/testing/2/hello -f /course/sc104/testing/2/staging.yaml
```

</details>
