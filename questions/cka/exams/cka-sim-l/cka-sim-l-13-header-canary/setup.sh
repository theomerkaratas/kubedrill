source /questions/_shared/exam.sh
gateway_crds
fresh_ns l-front-gw; fresh_ns l-catalog
kubectl -n l-catalog create service clusterip catalog --tcp=8080:8080
kubectl -n l-catalog create service clusterip catalog-canary --tcp=8080:8080
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: front-gw, namespace: l-front-gw}
spec:
  gatewayClassName: lab
  listeners:
    - name: http
      port: 80
      protocol: HTTP
      allowedRoutes: {namespaces: {from: All}}
YAML
