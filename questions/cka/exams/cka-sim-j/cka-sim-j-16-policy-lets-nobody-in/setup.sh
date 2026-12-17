source /questions/_shared/exam.sh
fresh_ns j-vault; fresh_ns j-office
kubectl -n j-vault run vault-web --image=nginx:1.27-alpine --labels=app=vault-web
kubectl -n j-vault expose pod vault-web --port=80
kubectl -n j-office run auditor --image=busybox:1.36 --labels=role=auditor --command -- sleep infinity
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: vault-web-policy, namespace: j-vault}
spec:
  podSelector: {matchLabels: {app: vault-web}}
  policyTypes: [Ingress, Egress]
  ingress:
    - from:
        - podSelector: {matchLabels: {role: audit}}
      ports: [{protocol: TCP, port: 8080}]
YAML
