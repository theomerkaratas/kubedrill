source /questions/_shared/exam.sh
fresh_ns kx-fleet
fresh_dir /course/crd-27
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd trucks.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: trucks.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Truck, plural: trucks, singular: truck}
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
              properties: {plate: {type: string}}
EOF
kubectl wait --for=condition=Established crd/trucks.lab.kubedrill.io --timeout=60s
KUBEDRILL_SETUP
