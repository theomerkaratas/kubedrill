# Printer column

`kubectl get tunnels` should show a column named `Region` with the value of `spec.region`. Change the CRD `tunnels.lab.kubedrill.io`.

<details>
<summary>Hint</summary>

`additionalPrinterColumns` belongs to the version.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd tunnels.lab.kubedrill.io --type=json -p '[{"op":"add","path":"/spec/versions/0/additionalPrinterColumns","value":[{"name":"Region","type":"string","jsonPath":".spec.region"}]}]'
```

</details>
