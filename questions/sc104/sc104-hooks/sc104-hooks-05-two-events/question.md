# One hook for install and upgrade

The migration Job in `/course/sc104/hooks/5/hello/templates/migrate.yaml` is a plain resource. Turn it into a hook which:

1. runs **before every install and before every upgrade**
2. has its previous Job deleted by Helm before a new one is created

<details>
<summary>Hint</summary>

`helm.sh/hook: pre-install,pre-upgrade` and `helm.sh/hook-delete-policy: before-hook-creation`

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sc104/hooks/5/hello/templates/migrate.yaml
t=$(cat $f)
printf '%s\n' "${t/  name:/  annotations:
    helm.sh/hook: pre-install,pre-upgrade
    helm.sh/hook-delete-policy: before-hook-creation
  name:}" > $f
```

</details>
