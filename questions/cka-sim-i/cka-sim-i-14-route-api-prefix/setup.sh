source /questions/_shared/exam.sh
gateway_crds
fresh_ns i-shopfront
kubectl -n i-shopfront create service clusterip pages-svc --tcp=80:80
kubectl -n i-shopfront create service clusterip orders-svc --tcp=8080:8080
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: shopfront-route, namespace: i-shopfront}
spec:
  parentRefs: [{name: shopfront-gw}]
  rules:
    - backendRefs: [{name: pages-svc, port: 80}]
YAML
