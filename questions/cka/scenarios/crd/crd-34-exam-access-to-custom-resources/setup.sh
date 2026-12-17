source /questions/_shared/exam.sh
fresh_ns kx-ops
fresh_dir /course/crd-34
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd sprinklers.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: sprinklers.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Sprinkler, plural: sprinklers, singular: sprinkler}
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
              properties: {zone: {type: string}}
EOF
kubectl wait --for=condition=Established crd/sprinklers.lab.kubedrill.io --timeout=60s
kubectl -n kx-ops create sa operator
KUBEDRILL_SETUP
