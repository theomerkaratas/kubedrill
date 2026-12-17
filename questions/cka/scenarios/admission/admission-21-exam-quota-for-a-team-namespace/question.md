# Quota for a team Namespace

Create ResourceQuota `team` in Namespace `jx-team`: at most `8` Pods, `2` CPUs of requests and `4Gi` of memory requests.

<details>
<summary>Hint</summary>

`kubectl create quota --hard=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n jx-team create quota team --hard=pods=8,requests.cpu=2,requests.memory=4Gi
```

</details>
