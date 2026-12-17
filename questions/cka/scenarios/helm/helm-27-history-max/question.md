# Too many revisions

Release `ticker` in Namespace `team-lynx` is upgraded many times a day, and every revision is stored as a Secret in the cluster. It was installed from `/course/27/chart`.

1. Look at how many revisions the Release has
2. Upgrade the Release to run `2` replicas, and make Helm keep **at most 3 revisions**

<details>
<summary>Hint 1</summary>

The number of revisions Helm keeps can be limited with a flag on `helm upgrade`.

</details>

<details>
<summary>Hint 2</summary>

`--history-max 3`

</details>

<details>
<summary>Show solution</summary>

```bash
helm history ticker -n team-lynx
kubectl -n team-lynx get secrets -l owner=helm

helm upgrade ticker /course/27/chart -n team-lynx \
  --set replicaCount=2 --history-max 3

helm history ticker -n team-lynx
kubectl -n team-lynx get secrets -l owner=helm
```

Helm 3 stores each revision in a Secret named `sh.helm.release.v1.<release>.v<revision>`. `--history-max` deletes the oldest ones. The default is 10.

</details>
