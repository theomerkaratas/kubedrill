source /questions/_shared/exam.sh
fresh_dir /course/crd-29
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd archives.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: archives.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Archive, plural: archives, singular: archive}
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
              properties: {retentionDays: {type: integer, description: Days an archive is kept before it is purged}}
EOF
kubectl wait --for=condition=Established crd/archives.lab.kubedrill.io --timeout=60s
sleep 5
KUBEDRILL_SETUP
