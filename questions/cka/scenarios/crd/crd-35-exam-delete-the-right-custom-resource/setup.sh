source /questions/_shared/exam.sh
fresh_ns kx-jobs
fresh_dir /course/crd-35
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd probe42s.lab.kubedrill.io --ignore-not-found --timeout=90s
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: probe42s.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Probe42, plural: probe42s, singular: probe42}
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
              properties: {url: {type: string}}
EOF
kubectl wait --for=condition=Established crd/probe42s.lab.kubedrill.io --timeout=60s
for p in "p-active active" "p-old1 orphaned" "p-old2 orphaned"; do set -- $p; kubectl apply -f - <<EOF
apiVersion: lab.kubedrill.io/v1
kind: Probe42
metadata:
  name: $1
  namespace: kx-jobs
  labels: {state: $2}
spec: {url: x}
EOF
done
KUBEDRILL_SETUP
