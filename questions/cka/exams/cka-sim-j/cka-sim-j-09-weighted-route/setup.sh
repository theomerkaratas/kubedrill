source /questions/_shared/exam.sh
gateway_crds
fresh_ns j-ingress-gw; fresh_ns j-storefront
kubectl -n j-storefront create service clusterip storefront-v1 --tcp=80:80
kubectl -n j-storefront create service clusterip storefront-v2 --tcp=80:80
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: shared-gw, namespace: j-ingress-gw}
spec:
  gatewayClassName: lab
  listeners:
    - name: http
      port: 80
      protocol: HTTP
      allowedRoutes: {namespaces: {from: All}}
YAML
