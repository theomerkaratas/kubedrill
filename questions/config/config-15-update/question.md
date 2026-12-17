# Change one value in place

ConfigMap `flags` in Namespace `cf15` has `dark_mode: "false"` and `beta: "false"`. Turn `dark_mode` on (`"true"`) and leave `beta` as it is.

<details>
<summary>Hint 1</summary>

`kubectl edit` works too.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cf15 patch configmap flags --type=merge -p '{"data":{"dark_mode":"true"}}'
```

Pods that mount it see the new value after a while. Pods that read it as an env var need a restart.

</details>
