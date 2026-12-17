source /questions/_shared/exam.sh
fresh_dir /course/crd-32
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd tunnels.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: tunnels.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Tunnel, plural: tunnels, singular: tunnel}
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
              properties: {region: {type: string}}
EOF
kubectl wait --for=condition=Established crd/tunnels.lab.kubedrill.io --timeout=60s
KUBEDRILL_SETUP
