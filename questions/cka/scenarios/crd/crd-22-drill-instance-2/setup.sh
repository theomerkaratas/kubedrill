source /questions/_shared/learn.sh
fresh_ns drcrd22
fresh_dir /course/drcrd22
kubectl delete crd websites.drcrd22.drill.io --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: websites.drcrd22.drill.io
spec:
  group: drcrd22.drill.io
  scope: Namespaced
  names: {kind: Website, plural: websites, singular: website}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
EOF
kubectl wait --for=condition=Established crd/websites.drcrd22.drill.io --timeout=60s
sleep 2
