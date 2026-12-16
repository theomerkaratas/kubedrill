source /questions/_shared/troubleshoot.sh
fresh_ns ts-auth
REPLICAS=2 deploy ts-auth login <<'EOF'
          image: nginx:1.25-alpine
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Service
metadata:
  name: login
  namespace: ts-auth
spec:
  selector:
    app: login
  ports:
    - port: 80
      targetPort: 8080
---
apiVersion: v1
kind: Pod
metadata:
  name: client
  namespace: ts-auth
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: client
      image: busybox:1.36
      command: ["sleep", "1d"]
EOF
kubectl -n ts-auth rollout status deployment/login --timeout=180s
kubectl -n ts-auth wait --for=condition=Ready pod/client --timeout=120s
