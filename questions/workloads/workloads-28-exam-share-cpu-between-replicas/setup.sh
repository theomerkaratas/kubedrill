source /questions/_shared/exam.sh
fresh_ns wx-batch
fresh_dir /course/workloads-28
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: Deployment
metadata: {name: render, namespace: wx-batch}
spec:
  replicas: 3
  selector:
    matchLabels: {app: render}
  template:
    metadata:
      labels: {app: render}
    spec:
      terminationGracePeriodSeconds: 0
      initContainers:
        - name: warmup
          image: busybox:1.36
          command: ["true"]
          resources: {requests: {cpu: "64", memory: 64Mi}}
      containers:
        - name: render
          image: busybox:1.36
          command: [sleep, 1d]
          resources: {requests: {cpu: "64", memory: 64Mi}}
EOF
KUBEDRILL_SETUP
