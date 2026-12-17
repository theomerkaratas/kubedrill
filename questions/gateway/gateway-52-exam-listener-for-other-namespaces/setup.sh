source /questions/_shared/exam.sh
fresh_ns gx-infra
fresh_dir /course/gateway-52
gateway_crds
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: edge, namespace: gx-infra}
spec:
  gatewayClassName: lab
  listeners:
    - name: http
      port: 80
      protocol: HTTP
      allowedRoutes:
        namespaces: {from: Same}
EOF
KUBEDRILL_SETUP
