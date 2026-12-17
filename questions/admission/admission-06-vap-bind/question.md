# Switch a policy on

ValidatingAdmissionPolicy `ad06-team-label` exists, but is not enforced anywhere. Create a binding `ad06-team-label` that **denies** violations in Namespace `ad06` only.

<details>
<summary>Hint 1</summary>

Select the Namespace with the label `kubernetes.io/metadata.name`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicyBinding
metadata: {name: ad06-team-label}
spec:
  policyName: ad06-team-label
  validationActions: [Deny]
  matchResources:
    namespaceSelector:
      matchLabels: {kubernetes.io/metadata.name: ad06}
EOF
sleep 8
```

It can take a few seconds until a new binding is active.

</details>
