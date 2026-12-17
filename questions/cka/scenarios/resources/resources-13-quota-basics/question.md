# A budget for a team

Create ResourceQuota `budget` in Namespace `resources-13`: all Pods together may request at most `1500m` CPU and `2Gi` memory, and there may be at most `6` Pods.

<details>
<summary>Hint</summary>

`kubectl create quota --hard=requests.cpu=...,requests.memory=...,pods=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n resources-13 create quota budget --hard=requests.cpu=1500m,requests.memory=2Gi,pods=6
```

</details>
