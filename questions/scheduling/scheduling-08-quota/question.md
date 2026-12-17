# Cap what a team can use

In Namespace `sc08`:

1. Create a ResourceQuota `team` which allows at most `2` Pods and `3` ConfigMaps
2. Try to create three Pods. Read the error on the third

<details>
<summary>Hint 1</summary>

`kubectl create quota --help`

</details>

<details>
<summary>Hint 2</summary>

`--hard=pods=2,configmaps=3`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sc08 create quota team --hard=pods=2,configmaps=3
sleep 3
kubectl -n sc08 run one --image=busybox:1.36 -- sleep 1d
kubectl -n sc08 run two --image=busybox:1.36 -- sleep 1d
kubectl -n sc08 run three --image=busybox:1.36 -- sleep 1d || echo "refused by the quota, as expected"
```

The third Pod is refused by the API server itself. It is never created, so there is no Pending Pod to look at.

</details>
