# Install a CNI operator with the right CIDR

The manifests for the Calico operator have been downloaded to `/course/sim-g/14/`. (This lab already has a CNI, so they are a trimmed copy: the CRD and the resources are real objects, no operator is started.)

1. Install `tigera-operator.yaml`. Its CRD is larger than what a client-side `kubectl apply` can store, so plain `kubectl apply -f` fails
2. Change `custom-resources.yaml` so that the Pod network CIDR is `10.213.0.0/16`, and create the resource

<details>
<summary>Hint</summary>

The error is about the size of an annotation, which only client-side apply writes. Look at `kubectl create`, or `kubectl apply --server-side`.

</details>

<details>
<summary>Show solution</summary>

```bash
d=/course/sim-g/14
kubectl apply --server-side -f $d/tigera-operator.yaml
kubectl wait --for=condition=Established crd/installations.operator.tigera.io --timeout=60s
sleep 3
sed -i -E 's|cidr: .*|cidr: 10.213.0.0/16|' $d/custom-resources.yaml
kubectl create -f $d/custom-resources.yaml
```

</details>
