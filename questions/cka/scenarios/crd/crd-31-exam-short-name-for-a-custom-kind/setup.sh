source /questions/_shared/exam.sh
fresh_dir /course/crd-31
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd certificaterotations.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: certificaterotations.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: CertificateRotation, plural: certificaterotations, singular: certificaterotation}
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
              properties: {every: {type: string}}
EOF
kubectl wait --for=condition=Established crd/certificaterotations.lab.kubedrill.io --timeout=60s
KUBEDRILL_SETUP
