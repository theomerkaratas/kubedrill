# Naming convention

Company policy says that test deployments are called `acme-<name>-test`. There is a base in `/course/k32/base` and an overlay in `/course/k32/overlays/test`, which already targets the existing Namespace `k-mailbox`.

1. Change the overlay, so that all resources get the prefix `acme-` and the suffix `-test`
2. Deploy the overlay

<details>
<summary>Hint 1</summary>

There is one field for each of the two.

</details>

<details>
<summary>Hint 2</summary>

`namePrefix` and `nameSuffix`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k32/overlays/test
cat >> kustomization.yaml <<EOF
namePrefix: acme-
nameSuffix: -test
EOF

kubectl kustomize . | grep '  name:'
kubectl apply -k .
kubectl -n k-mailbox get deploy,svc
```

</details>
