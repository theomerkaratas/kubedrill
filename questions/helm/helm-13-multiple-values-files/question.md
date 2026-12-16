# Layer several values files

The portal is deployed with one values file shared by all regions and one file per region. Both are in `/course/13`: `common.yaml` and `eu.yaml`.

1. Install chart `podinfo/podinfo` version `6.7.1` as Release `portal` in Namespace `portal`. The Namespace does not exist yet
2. Use **both** files. Where they disagree, `eu.yaml` must win
3. For the first week, `logLevel` must be `error`, whatever the files say
4. Do not modify either file

<details>
<summary>Hint 1</summary>

`-f` can be given more than once. Think about the order, and about what beats a file.

</details>

<details>
<summary>Hint 2</summary>

`-f common.yaml -f eu.yaml --set logLevel=error`. The file further to the right wins.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/13
cat common.yaml eu.yaml

helm install portal podinfo/podinfo --version 6.7.1 \
  -n portal --create-namespace \
  -f common.yaml -f eu.yaml --set logLevel=error

helm get values portal -n portal
```

With several `-f` flags, the file further to the right wins. `--set` wins over all files. Keys that appear in only one file are kept.

</details>
