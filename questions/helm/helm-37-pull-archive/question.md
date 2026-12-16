# Prepare an offline installation

Production has no internet access. The chart has to be downloaded first and installed from the file.

1. Download chart `podinfo/podinfo` version `6.7.0` as a `.tgz` file into `/course/37/`. Do not unpack it
2. Install Release `offline-web` in Namespace `team-yak` **from that file**, with `2` replicas. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

There is a command which downloads a chart without installing it. A path to a `.tgz` can be used as the chart in `helm install`.

</details>

<details>
<summary>Hint 2</summary>

`helm pull podinfo/podinfo --version 6.7.0 -d /course/37`

</details>

<details>
<summary>Show solution</summary>

```bash
helm pull podinfo/podinfo --version 6.7.0 -d /course/37
ls -l /course/37

helm install offline-web /course/37/podinfo-6.7.0.tgz \
  -n team-yak --create-namespace --set replicaCount=2
```

`helm pull` downloads the packaged chart. Add `--untar` if you want the directory instead.

</details>
