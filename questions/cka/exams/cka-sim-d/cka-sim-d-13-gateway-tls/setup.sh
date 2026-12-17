source /questions/_shared/exam.sh
gateway_crds
fresh_ns d-portal
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: lab}
spec: {controllerName: kubedrill.io/none}
---
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: portal, namespace: d-portal}
spec:
  tls:
    - hosts: [portal.d.test]
      secretName: portal-tls
  rules:
    - host: portal.d.test
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service: {name: portal, port: {number: 8080}}
YAML
