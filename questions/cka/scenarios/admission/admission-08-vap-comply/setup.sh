source /questions/_shared/learn.sh
fresh_ns ad08
fresh_dir /course/ad08
kubectl delete validatingadmissionpolicybinding ad08-team-label --ignore-not-found
kubectl delete validatingadmissionpolicy ad08-team-label --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicy
metadata: {name: ad08-team-label}
spec:
  failurePolicy: Fail
  matchConstraints:
    resourceRules:
      - apiGroups: [""]
        apiVersions: [v1]
        operations: [CREATE]
        resources: [configmaps]
  validations:
    - expression: "object.metadata.name == 'kube-root-ca.crt' || (has(object.metadata.labels) && 'team' in object.metadata.labels)"
      message: "every ConfigMap needs a team label"
---
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicyBinding
metadata: {name: ad08-team-label}
spec:
  policyName: ad08-team-label
  validationActions: [Deny]
  matchResources:
    namespaceSelector:
      matchLabels: {kubernetes.io/metadata.name: ad08}
EOF
sleep 8
