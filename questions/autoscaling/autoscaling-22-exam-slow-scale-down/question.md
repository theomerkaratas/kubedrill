# Slow scale down

HPA `encoder` in Namespace `ux-video` removes Pods too quickly after traffic spikes. Configure it to wait `240` seconds before scaling down, and to remove at most `1` Pod every `60` seconds.

<details>
<summary>Hint</summary>

`behavior.scaleDown`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ux-video patch hpa encoder --type=merge -p '{"spec":{"behavior":{"scaleDown":{"stabilizationWindowSeconds":240,"policies":[{"type":"Pods","value":1,"periodSeconds":60}]}}}}'
```

</details>
