source /questions/_shared/exam.sh
fresh_ns crd-37
kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: tickets.c37.kubedrill.io}
spec:
  group: c37.kubedrill.io
  scope: Namespaced
  names: {kind: Ticket, plural: tickets, singular: ticket}
  versions: [{name: v1, served: true, storage: true, schema: {openAPIV3Schema: {type: object, x-kubernetes-preserve-unknown-fields: true}}}]
YAML
kubectl wait --for=condition=Established crd/tickets.c37.kubedrill.io --timeout=60s
