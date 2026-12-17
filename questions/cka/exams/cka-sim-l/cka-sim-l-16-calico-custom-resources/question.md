# Configure Calico through the operator

A Calico `custom-resources.yaml` is in `/course/sim-l/16/`. The `Installation` CRD of the Tigera operator is already installed (the operator itself doesn't run here, so the object is checked and your CNI stays as it is).

Change the file so that the IP pool uses the CIDR `10.214.0.0/16` with `VXLAN` encapsulation, and apply it.

<details>
<summary>Hint</summary>

`spec.calicoNetwork.ipPools[]` has `cidr` and `encapsulation`.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-l/16/custom-resources.yaml
sed -i 's|192.168.0.0/16|10.214.0.0/16|; s|VXLANCrossSubnet|VXLAN|' $f
kubectl apply -f $f
```

</details>
