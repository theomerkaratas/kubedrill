source /questions/_shared/exam.sh
fresh_dir /course/crd-28
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd lanterns.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: lanterns.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Lantern, plural: lanterns, singular: lantern}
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
              properties: {size: {type: string}}
EOF
kubectl wait --for=condition=Established crd/lanterns.lab.kubedrill.io --timeout=60s
kubectl delete crd wicks.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: wicks.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Wick, plural: wicks, singular: wick}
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
              properties: {size: {type: string}}
EOF
kubectl wait --for=condition=Established crd/wicks.lab.kubedrill.io --timeout=60s
KUBEDRILL_SETUP
