# What is in this package?

A vendor sent you the chart package `/course/32/mystery-0.9.4.tgz` and nothing else.

1. **Without unpacking it**, find the version of the application it installs and write only that number to `/course/32/app-version.txt`
2. Save the default values of the chart to `/course/32/defaults.yaml`
3. Install the package as Release `mystery` in Namespace `team-sphinx`. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

`helm show` works on a `.tgz` file too.

</details>

<details>
<summary>Hint 2</summary>

`helm show chart <file.tgz>` prints `appVersion`, and `helm show values <file.tgz>` prints the defaults.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/32
helm show chart mystery-0.9.4.tgz          # look for appVersion
echo 3.8.1 > app-version.txt

helm show values mystery-0.9.4.tgz > defaults.yaml

helm install mystery ./mystery-0.9.4.tgz -n team-sphinx --create-namespace
```

`helm show` has four useful subcommands: `chart`, `values`, `readme` and `all`. They work on a `.tgz`, a directory and a `repo/chart` name alike.

</details>
