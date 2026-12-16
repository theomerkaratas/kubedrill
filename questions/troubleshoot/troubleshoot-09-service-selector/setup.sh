source /questions/_shared/troubleshoot.sh
fresh_ns ts-cart
REPLICAS=2 deploy ts-cart cart <<'EOF'
          image: nginx:1.25-alpine
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Service
metadata:
  name: cart
  namespace: ts-cart
spec:
  selector:
    app: cart-svc
  ports:
    - port: 80
      targetPort: 80
---
apiVersion: v1
kind: Pod
metadata:
  name: client
  namespace: ts-cart
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: client
      image: busybox:1.36
      command: ["sleep", "1d"]
EOF
kubectl -n ts-cart rollout status deployment/cart --timeout=180s
kubectl -n ts-cart wait --for=condition=Ready pod/client --timeout=120s
