source /questions/_shared/learn.sh
fresh_ns drcrd25
fresh_dir /course/drcrd25
kubectl delete crd tickets.drcrd25.drill.io --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: tickets.drcrd25.drill.io
spec:
  group: drcrd25.drill.io
  scope: Namespaced
  names: {kind: Ticket, plural: tickets, singular: ticket}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
EOF
kubectl wait --for=condition=Established crd/tickets.drcrd25.drill.io --timeout=60s
sleep 2
