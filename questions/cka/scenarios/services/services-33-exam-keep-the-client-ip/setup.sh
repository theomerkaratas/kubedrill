source /questions/_shared/exam.sh
fresh_ns dx-waf
fresh_dir /course/services-33
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: waf, namespace: dx-waf}
spec:
  selector:
    matchLabels: {app: waf}
  template:
    metadata:
      labels: {app: waf}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
kubectl -n dx-waf create service nodeport waf --tcp=80:80
KUBEDRILL_SETUP
