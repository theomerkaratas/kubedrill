source /questions/_shared/learn.sh
fresh_ns ad07
fresh_dir /course/ad07
kubectl delete validatingadmissionpolicybinding ad07-team-label --ignore-not-found
kubectl delete validatingadmissionpolicy ad07-team-label --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicy
metadata: {name: ad07-team-label}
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
metadata: {name: ad07-team-label}
spec:
  policyName: ad07-team-label
  validationActions: [Warn]
  matchResources:
    namespaceSelector:
      matchLabels: {kubernetes.io/metadata.name: ad07}
EOF
sleep 8
