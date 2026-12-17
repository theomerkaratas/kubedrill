source /questions/_shared/learn.sh
fresh_ns cr12
fresh_dir /course/cr12
kubectl delete crd reports.cr12.example.com --ignore-not-found --timeout=60s
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: reports.cr12.example.com
spec:
  group: cr12.example.com
  scope: Namespaced
  names: {kind: Report, plural: reports, singular: report}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          properties:
            spec:
              type: object
              properties:
                format: {type: string}
EOF
kubectl wait --for=condition=Established crd/reports.cr12.example.com --timeout=60s
