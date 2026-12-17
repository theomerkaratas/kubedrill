source /questions/_shared/learn.sh
fresh_ns sv07
fresh_dir /course/sv07
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: api, namespace: sv07, labels: {app: api}}
spec:
  containers:
    - name: api
      image: nginx:1.27-alpine
      ports: [{name: http, containerPort: 80}]
EOF
