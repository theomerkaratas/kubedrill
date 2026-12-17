source /questions/_shared/exam.sh
fresh_ns cx-rotate
fresh_dir /course/config-35
node_sh <<'KUBEDRILL_SETUP'
kubectl -n cx-rotate create secret generic db-pass --from-literal=PASS=x
kubectl -n cx-rotate create secret generic db-pass-old --from-literal=PASS=y
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: billing, namespace: cx-rotate}
spec:
  selector:
    matchLabels: {app: billing}
  template:
    metadata:
      labels: {app: billing}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", envFrom: [{secretRef: {name: db-pass}}]}
EOF
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: exports, namespace: cx-rotate}
spec:
  selector:
    matchLabels: {app: exports}
  template:
    metadata:
      labels: {app: exports}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
      volumes: [{name: s, secret: {secretName: db-pass}}]
EOF
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: frontend, namespace: cx-rotate}
spec:
  selector:
    matchLabels: {app: frontend}
  template:
    metadata:
      labels: {app: frontend}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", envFrom: [{secretRef: {name: db-pass-old}}]}
EOF
KUBEDRILL_SETUP
