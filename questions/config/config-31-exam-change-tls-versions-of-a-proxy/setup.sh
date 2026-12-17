source /questions/_shared/exam.sh
fresh_ns cx-edge
fresh_dir /course/config-31
node_sh <<'KUBEDRILL_SETUP'
kubectl -n cx-edge create configmap proxy-conf --from-literal='tls.conf=ssl_protocols TLSv1.2 TLSv1.3;'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: proxy, namespace: cx-edge}
spec:
  selector:
    matchLabels: {app: proxy}
  template:
    metadata:
      labels: {app: proxy}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: c, mountPath: /etc/nginx/conf.d}]}
      volumes: [{name: c, configMap: {name: proxy-conf}}]
EOF
KUBEDRILL_SETUP
