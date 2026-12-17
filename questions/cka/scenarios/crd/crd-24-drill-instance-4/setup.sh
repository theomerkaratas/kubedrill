source /questions/_shared/learn.sh
fresh_ns drcrd24
fresh_dir /course/drcrd24
kubectl delete crd queues.drcrd24.drill.io --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: queues.drcrd24.drill.io
spec:
  group: drcrd24.drill.io
  scope: Namespaced
  names: {kind: Queue, plural: queues, singular: queue}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
EOF
kubectl wait --for=condition=Established crd/queues.drcrd24.drill.io --timeout=60s
sleep 2
