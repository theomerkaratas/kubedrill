# A new chart repository

Your company mirrors its charts at `https://stefanprodan.github.io/podinfo`.

1. Add this Helm repository under the name `acme` and update it
2. Save the list of configured repositories to `/course/31/repos.txt`
3. Install chart `podinfo` version `6.7.1` **from the `acme` repository** as Release `acme-web` in Namespace `team-phoenix`. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

All three steps are subcommands of `helm repo` or a plain `helm install` with the repository name in front of the chart.

</details>

<details>
<summary>Hint 2</summary>

`helm repo add acme <url>`, `helm repo update acme`, `helm repo list`, then install `acme/podinfo`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm repo add acme https://stefanprodan.github.io/podinfo
helm repo update acme
helm repo list > /course/31/repos.txt

helm search repo acme
helm install acme-web acme/podinfo --version 6.7.1 -n team-phoenix --create-namespace
```

Commands to know: `helm repo add`, `helm repo update`, `helm repo list`, `helm repo remove`.

</details>
