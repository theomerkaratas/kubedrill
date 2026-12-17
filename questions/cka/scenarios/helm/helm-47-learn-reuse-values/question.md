# The upgrade that forgot everything

Release `shop` in Namespace `h47` is in production. You have been asked for one thing: change `message` to `sale`.

1. First look at which values were set on this release
2. Preview the naive upgrade with `--dry-run` and find out what else it would change
3. Do the upgrade so that `message` becomes `sale` and **everything else stays as it is**

The chart is in `/course/h47/chart`.

<details>
<summary>Hint 1</summary>

`helm get values shop -n h47`

</details>

<details>
<summary>Hint 2</summary>

There is a flag that means "start from the values this release already has".

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values shop -n h47

# the naive way, only previewed: look at replicas
helm upgrade shop /course/h47/chart -n h47 --set message=sale --dry-run | grep replicas

helm upgrade shop /course/h47/chart -n h47 --reuse-values --set message=sale
helm get values shop -n h47
```

The dry run shows `replicas: 1`: the naive upgrade would have scaled production from 3 Pods to 1. `--reuse-values` starts from the values of the current revision and puts your change on top.

</details>
