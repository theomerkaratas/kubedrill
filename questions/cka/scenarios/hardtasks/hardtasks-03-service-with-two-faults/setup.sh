source /questions/_shared/constraint.sh
fresh_dir /course/hard/3
fresh_ns hard-webshop
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: shop
  namespace: hard-webshop
spec:
  replicas: 2
  selector:
    matchLabels: {app: shop}
  template:
    metadata:
      labels: {app: shop}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
YAML
kubectl -n hard-webshop rollout status deploy/shop --timeout=180s
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: shop, namespace: hard-webshop}
spec:
  selector: {app: shop, tier: frontend}
  ports: [{port: 80, targetPort: 8080}]
YAML
kubectl -n hard-webshop run client --image=busybox:1.36 --command -- sleep 1d
kubectl -n hard-webshop wait --for=condition=Ready pod/client --timeout=180s
freeze h03 deploy/shop hard-webshop "$SAME_SPEC"
