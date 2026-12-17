source /questions/_shared/learn.sh
fresh_ns gw27
fresh_dir /course/gw27
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
kubectl -n gw27 create service clusterip blog --tcp=80:80
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: web, namespace: gw27}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: http, protocol: HTTP, port: 80}
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: blog, namespace: gw27}
spec:
  parentRefs: [{name: wbe}]
  rules:
    - backendRefs: [{name: blog, port: 80}]
EOF
