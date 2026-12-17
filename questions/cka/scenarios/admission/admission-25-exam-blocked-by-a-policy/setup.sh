source /questions/_shared/exam.sh
fresh_ns jx-owner
fresh_dir /course/admission-25
node_sh <<'KUBEDRILL_SETUP'
kubectl delete validatingadmissionpolicybinding jx-owner-label --ignore-not-found
kubectl delete validatingadmissionpolicy jx-owner-label --ignore-not-found
kubectl apply -f - <<'EOF'
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicy
metadata: {name: jx-owner-label}
spec:
  failurePolicy: Fail
  matchConstraints:
    resourceRules:
      - apiGroups: [apps]
        apiVersions: [v1]
        operations: [CREATE, UPDATE]
        resources: [deployments]
  validations:
    - expression: 'has(object.metadata.labels) && "owner" in object.metadata.labels'
      message: every Deployment needs an owner label
---
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicyBinding
metadata: {name: jx-owner-label}
spec:
  policyName: jx-owner-label
  validationActions: [Deny]
  matchResources:
    namespaceSelector:
      matchLabels: {kubernetes.io/metadata.name: jx-owner}
EOF
sleep 5
KUBEDRILL_SETUP
