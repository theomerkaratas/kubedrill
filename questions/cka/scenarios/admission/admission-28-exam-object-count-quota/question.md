# Object count quota

Namespace `jx-count` may hold at most `3` Deployments and `0` Services of type NodePort. Create ResourceQuota `objects`.

<details>
<summary>Hint</summary>

`count/deployments.apps` and `services.nodeports`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n jx-count create quota objects --hard=count/deployments.apps=3,services.nodeports=0
```

</details>
