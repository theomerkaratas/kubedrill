source /questions/_shared/constraint.sh
fresh_ns shop-checkout
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: checkout
  namespace: shop-checkout
spec:
  replicas: 2
  selector:
    matchLabels: {app: checkout}
  template:
    metadata:
      labels: {app: checkout}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
YAML
kubectl -n shop-checkout rollout status deploy/checkout --timeout=180s
kubectl -n shop-checkout create service clusterip checkout --tcp=80:80
kubectl -n shop-checkout patch svc checkout -p '{"spec":{"selector":{"app":"chekout"}}}'
freeze t01 deploy/checkout shop-checkout "$SAME_SPEC"
