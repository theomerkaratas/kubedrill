# No latest tag

Deployments in Namespace `jx-tags` must not use an image tag `latest` in their **first container**. Create a ValidatingAdmissionPolicy and binding, both named `jx-no-latest`, scoped to that Namespace.

<details>
<summary>Hint</summary>

CEL strings have `endsWith`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicy
metadata: {name: jx-no-latest}
spec:
  failurePolicy: Fail
  matchConstraints:
    resourceRules:
      - apiGroups: [apps]
        apiVersions: [v1]
        operations: [CREATE, UPDATE]
        resources: [deployments]
  validations:
    - expression: '!object.spec.template.spec.containers[0].image.endsWith(":latest")'
      message: no latest tag
---
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicyBinding
metadata: {name: jx-no-latest}
spec:
  policyName: jx-no-latest
  validationActions: [Deny]
  matchResources:
    namespaceSelector:
      matchLabels: {kubernetes.io/metadata.name: jx-tags}
EOF
```

</details>
