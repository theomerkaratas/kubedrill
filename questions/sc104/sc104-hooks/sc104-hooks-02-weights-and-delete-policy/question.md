# Order two hooks and clean them up

The chart in `/course/sc104/hooks/2/hello` has two `pre-upgrade` hook Jobs, `backup` and `notify`.

1. Give `backup` the weight `-5` and `notify` the weight `5`, so the backup runs first
2. Both Jobs must be deleted by Helm after they have succeeded

<details>
<summary>Hint</summary>

Annotation values are strings: quote the numbers.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/hooks/2/hello
sed -i '/helm.sh\/hook: pre-upgrade/a\    helm.sh/hook-weight: "-5"\n    helm.sh/hook-delete-policy: hook-succeeded' templates/backup.yaml
sed -i '/helm.sh\/hook: pre-upgrade/a\    helm.sh/hook-weight: "5"\n    helm.sh/hook-delete-policy: hook-succeeded' templates/notify.yaml
```

</details>
