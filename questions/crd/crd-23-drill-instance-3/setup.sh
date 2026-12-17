source /questions/_shared/learn.sh
fresh_ns drcrd23
fresh_dir /course/drcrd23
kubectl delete crd reports.drcrd23.drill.io --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: reports.drcrd23.drill.io
spec:
  group: drcrd23.drill.io
  scope: Namespaced
  names: {kind: Report, plural: reports, singular: report}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
EOF
kubectl wait --for=condition=Established crd/reports.drcrd23.drill.io --timeout=60s
sleep 2
