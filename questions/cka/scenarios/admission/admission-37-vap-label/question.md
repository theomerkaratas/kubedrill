# Every Deployment needs an owner

In Namespace `admission-37`, Deployments without a label `owner` must be rejected. Create policy and binding, both named `admission-37-owner`.

<details>
<summary>Hint</summary>

`has(object.metadata.labels) && 'owner' in object.metadata.labels`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicy
metadata: {name: admission-37-owner}
spec:
  matchConstraints:
    resourceRules:
      - {apiGroups: [apps], apiVersions: [v1], operations: [CREATE], resources: [deployments]}
  validations:
    - expression: "has(object.metadata.labels) && 'owner' in object.metadata.labels"
---
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicyBinding
metadata: {name: admission-37-owner}
spec:
  policyName: admission-37-owner
  validationActions: [Deny]
  matchResources:
    namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: admission-37}}
YAML
```

</details>
