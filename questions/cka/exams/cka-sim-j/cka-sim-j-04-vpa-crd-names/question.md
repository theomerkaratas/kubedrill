# Which CRDs belong to the VPA?

Write the names of all CustomResourceDefinitions that belong to the **VerticalPodAutoscaler** into `/course/sim-j/4/vpa-crds.txt`, one name per line.

<details>
<summary>Hint</summary>

`kubectl get crd` and `grep`. Only the names, nothing else.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get crd -o name | grep -i verticalpodautoscaler | cut -d/ -f2 > /course/sim-j/4/vpa-crds.txt
```

</details>
