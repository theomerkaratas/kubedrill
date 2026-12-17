# Install the newest certified version

Team Lyra is only allowed to run the `6.6.x` line of podinfo. Newer minor versions have not been certified yet. The Helm repository `podinfo` is already configured.

1. Find the **newest chart version in the 6.6 line** of `podinfo/podinfo`
2. Write only that version number to `/course/11/version.txt`
3. Install that version as Release `lyra-web` in Namespace `team-lyra`. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

`helm search repo` can show more than the latest version, and it accepts a version constraint.

</details>

<details>
<summary>Hint 2</summary>

`helm search repo podinfo/podinfo --version '~6.6.0'` shows the newest `6.6.x`.

</details>

<details>
<summary>Show solution</summary>

```bash
# All published versions
helm search repo podinfo/podinfo --versions | head -20

# With a version constraint, Helm shows the newest version that matches
helm search repo podinfo/podinfo --version '~6.6.0'

version=$(helm search repo podinfo/podinfo --version '~6.6.0' -o json | grep -o '"version":"[^"]*"' | cut -d'"' -f4)
echo "$version" > /course/11/version.txt

helm install lyra-web podinfo/podinfo --version "$version" -n team-lyra --create-namespace
helm list -n team-lyra
```

In the exam you can simply read the number from the `CHART VERSION` column and type it. `~6.6.0` means `>=6.6.0, <6.7.0`. Without `--version`, Helm installs the newest chart in the repository.

</details>
