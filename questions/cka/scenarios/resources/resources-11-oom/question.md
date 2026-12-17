# Killed for memory

Deployment `cruncher` in Namespace `resources-11` needs about `60Mi` of memory and is killed again and again. Set its memory limit to `160Mi` and get it stable.

<details>
<summary>Hint</summary>

`kubectl set resources deployment ... --limits=memory=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n resources-11 set resources deployment cruncher --requests=memory=64Mi --limits=memory=160Mi
kubectl -n resources-11 rollout status deployment cruncher --timeout=180s
```

</details>
