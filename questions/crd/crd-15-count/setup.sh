source /questions/_shared/learn.sh
fresh_ns cr15
fresh_dir /course/cr15
kubectl delete crd reports.cr15.example.com --ignore-not-found --timeout=60s
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: reports.cr15.example.com
spec:
  group: cr15.example.com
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
kubectl wait --for=condition=Established crd/reports.cr15.example.com --timeout=60s
for x in "cr15 daily" "cr15 weekly" "default cr15-hidden"; do
  set -- $x
  printf '%s\n' 'apiVersion: cr15.example.com/v1' 'kind: Report' "metadata: {name: $2, namespace: $1}" 'spec: {format: pdf}' | kubectl apply -f -
done
