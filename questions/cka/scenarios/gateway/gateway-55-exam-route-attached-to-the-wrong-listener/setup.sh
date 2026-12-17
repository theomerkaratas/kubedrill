source /questions/_shared/exam.sh
fresh_ns gx-docs
fresh_dir /course/gateway-55
gateway_crds
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: edge, namespace: gx-docs}
spec:
  gatewayClassName: lab
  listeners:
    - {name: web, port: 80, protocol: HTTP}
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: docs, namespace: gx-docs}
spec:
  parentRefs: [{name: edge, sectionName: http}]
  rules:
    - backendRefs: [{name: docs, port: 80}]
EOF
KUBEDRILL_SETUP
