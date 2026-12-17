source /questions/_shared/exam.sh
kubectl delete crd pools.c42.kubedrill.io --ignore-not-found --timeout=60s
kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: pools.c42.kubedrill.io}
spec:
  group: c42.kubedrill.io
  scope: Namespaced
  names: {kind: Pool, plural: pools, singular: pool}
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
                size: {type: integer}
YAML
