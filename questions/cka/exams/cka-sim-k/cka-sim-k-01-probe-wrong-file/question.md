# A Pod template that does not stay up

A Pod template is in `/course/sim-k/1/red-probe.yaml`. Used as it is, the Pod does not stay up.

Fix the template and create the Pod from it. It must be stable: no crashes, no restarts. **Do not change the `args:` section.**

<details>
<summary>Hint</summary>

Read what the args create, and then what the liveness probe looks for.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-k/1/red-probe.yaml
sed -i 's|/tmp/heathy|/tmp/healthy|' $f
kubectl apply -f $f
kubectl -n k-probe wait --for=condition=Ready pod/red-probe --timeout=180s
```

</details>
