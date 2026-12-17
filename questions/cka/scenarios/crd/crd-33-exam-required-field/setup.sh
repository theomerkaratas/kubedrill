source /questions/_shared/exam.sh
fresh_ns kx-dns
fresh_dir /course/crd-33
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd zones.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: zones.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Zone, plural: zones, singular: zone}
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
              properties: {domain: {type: string}, ttl: {type: integer}}
EOF
kubectl wait --for=condition=Established crd/zones.lab.kubedrill.io --timeout=60s
KUBEDRILL_SETUP
