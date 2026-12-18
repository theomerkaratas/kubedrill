# A canary for a StatefulSet

StatefulSet `cache` in Namespace `harder-04` runs 4 Pods on `nginx:1.26-alpine`.

Roll out `nginx:1.27-alpine` as a **canary**: only the Pod with the highest number gets the new image, the other three stay on the old one. The update strategy must stay `RollingUpdate`, so the rest can be updated later by changing one number.

**Constraints**
- Keep the update strategy `RollingUpdate`
- Do **not** delete or recreate the StatefulSet

<details>
<summary>Hint</summary>

A RollingUpdate strategy has a `partition`. Pods with an ordinal below it are not updated.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n harder-04"
$n patch statefulset cache -p '{"spec":{"updateStrategy":{"type":"RollingUpdate","rollingUpdate":{"partition":3}}}}'
$n set image statefulset cache web=nginx:1.27-alpine
sleep 15
```

</details>
