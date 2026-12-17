source /questions/_shared/exam.sh
fresh_ns f-web
kubectl -n f-web run web-probe --image=nginx:1.27-alpine --labels=app=web-probe
kubectl -n f-web expose pod web-probe --name=web-probe-svc --port=80
kubectl -n f-web wait --for=condition=Ready pod/web-probe --timeout=180s
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: default-deny, namespace: f-web}
spec:
  podSelector: {}
  policyTypes: [Ingress]
YAML
