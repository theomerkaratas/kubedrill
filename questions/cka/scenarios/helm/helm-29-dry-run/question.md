# What would this upgrade do?

The change board wants to see an upgrade before they approve it. Release `quote-api` in Namespace `team-indus` currently runs `podinfo/podinfo` version `6.7.0`.

1. Save the output of an upgrade to chart version `6.7.1` with `3` replicas to `/course/29/preview.txt`, **without performing it**
2. The Release must still be at revision `1` afterwards

<details>
<summary>Hint 1</summary>

You want everything an upgrade would do, except the doing. There is a flag for that.

</details>

<details>
<summary>Hint 2</summary>

Add `--dry-run` to the `helm upgrade` command and redirect the output into the file.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade quote-api podinfo/podinfo -n team-indus --version 6.7.1 \
  --set replicaCount=3 --dry-run > /course/29/preview.txt

grep -E 'helm.sh/chart|replicas:' /course/29/preview.txt
helm history quote-api -n team-indus
```

`--dry-run` renders the manifests and prints them, but stores no new revision and changes nothing in the cluster. `--dry-run=server` also lets the API server take part, for example for charts which use `lookup`.

</details>
