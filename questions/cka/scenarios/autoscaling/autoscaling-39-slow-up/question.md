# Wait before scaling up

HPA `queue` in `autoscaling-39` reacts to every short spike. Make it wait for `120` seconds of sustained load before scaling up.

<details>
<summary>Hint</summary>

`behavior.scaleUp.stabilizationWindowSeconds`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n autoscaling-39 patch hpa queue --type=merge -p '{"spec":{"behavior":{"scaleUp":{"stabilizationWindowSeconds":120}}}}'
```

</details>
