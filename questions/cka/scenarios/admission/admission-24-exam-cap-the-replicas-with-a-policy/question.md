# Cap the replicas with a policy

Deployments in Namespace `jx-cap` must not have more than `5` replicas. Implement it with a ValidatingAdmissionPolicy and a ValidatingAdmissionPolicyBinding, both named `jx-replica-cap`, which apply **only** to that Namespace.

<details>
<summary>Hint</summary>

CEL: `object.spec.replicas <= 5`. Scope the binding with a `namespaceSelector` on `kubernetes.io/metadata.name`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicy
metadata: {name: jx-replica-cap}
spec:
  failurePolicy: Fail
  matchConstraints:
    resourceRules:
      - apiGroups: [apps]
        apiVersions: [v1]
        operations: [CREATE, UPDATE]
        resources: [deployments]
  validations:
    - expression: 'object.spec.replicas <= 5'
      message: at most 5 replicas
---
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicyBinding
metadata: {name: jx-replica-cap}
spec:
  policyName: jx-replica-cap
  validationActions: [Deny]
  matchResources:
    namespaceSelector:
      matchLabels: {kubernetes.io/metadata.name: jx-cap}
EOF
```

</details>
