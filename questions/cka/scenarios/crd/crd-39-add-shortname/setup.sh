source /questions/_shared/exam.sh
kubectl delete crd certificaterules.c39.kubedrill.io --ignore-not-found --timeout=60s
kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: certificaterules.c39.kubedrill.io}
spec:
  group: c39.kubedrill.io
  scope: Namespaced
  names: {kind: CertificateRule, plural: certificaterules, singular: certificaterule}
  versions: [{name: v1, served: true, storage: true, schema: {openAPIV3Schema: {type: object}}}]
YAML
