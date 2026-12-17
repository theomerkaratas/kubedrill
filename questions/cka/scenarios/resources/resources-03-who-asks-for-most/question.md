# Who asks for the most memory?

Namespace `inventory` contains four Deployments (scaled to 0, they don't need to run). Each one writes its memory request in a different unit.

1. Write the name of the Deployment with the **largest** memory request into `/course/resources/3/largest`
2. Write the name of the Deployment with the **smallest** memory request into `/course/resources/3/smallest`
3. Write the largest request **in bytes**, as a plain number, into `/course/resources/3/bytes`

<details>
<summary>Hint</summary>

`kubectl -n inventory get deploy -o custom-columns='NAME:.metadata.name,MEM:.spec.template.spec.containers[0].resources.requests.memory'`, then convert each to bytes.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n inventory get deploy -o custom-columns='NAME:.metadata.name,MEM:.spec.template.spec.containers[0].resources.requests.memory'
# alpha   750M     = 750000000
# bravo   720Mi    = 754974720   largest
# charlie 715000Ki = 732160000   smallest
# delta   742M     = 742000000
echo bravo > /course/resources/3/largest
echo charlie > /course/resources/3/smallest
echo $((720 * 1024 * 1024)) > /course/resources/3/bytes
```

</details>
