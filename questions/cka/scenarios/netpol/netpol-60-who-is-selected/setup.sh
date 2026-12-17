source /questions/_shared/exam.sh
fresh_ns netpol-60
fresh_dir /course/netpol/60
for p in ant:prod bee:dev cat:staging dog:test elk:prod; do kubectl -n netpol-60 run ${p%%:*} --image=nginx:1.27-alpine --labels=env=${p##*:}; done
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: strict, namespace: netpol-60}
spec:
  podSelector:
    matchExpressions: [{key: env, operator: In, values: [prod, staging]}]
  policyTypes: [Ingress]
YAML
