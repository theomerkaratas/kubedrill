source /questions/_shared/exam.sh
fresh_ns kx-pool
fresh_dir /course/crd-30
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd pools.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: pools.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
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
              properties: {size: {type: integer}}
EOF
kubectl wait --for=condition=Established crd/pools.lab.kubedrill.io --timeout=60s
KUBEDRILL_SETUP
