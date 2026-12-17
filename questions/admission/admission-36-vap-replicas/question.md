# No more than five replicas

Create ValidatingAdmissionPolicy `admission-36-max-replicas` which rejects Deployments with more than `5` replicas, and a binding of the same name that applies it **only to Namespace `admission-36`**.

<details>
<summary>Hint</summary>

`object.spec.replicas <= 5`, and a `namespaceSelector` on `kubernetes.io/metadata.name`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicy
metadata: {name: admission-36-max-replicas}
spec:
  matchConstraints:
    resourceRules:
      - {apiGroups: [apps], apiVersions: [v1], operations: [CREATE, UPDATE], resources: [deployments]}
  validations:
    - expression: object.spec.replicas <= 5
---
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicyBinding
metadata: {name: admission-36-max-replicas}
spec:
  policyName: admission-36-max-replicas
  validationActions: [Deny]
  matchResources:
    namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: admission-36}}
YAML
```

</details>
