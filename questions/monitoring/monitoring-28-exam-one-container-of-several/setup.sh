source /questions/_shared/exam.sh
fresh_ns mx-mesh
fresh_dir /course/monitoring-28
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: gateway, namespace: mx-mesh}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo app booted; sleep 1d"]}
    - {name: proxy, image: "busybox:1.36", command: [sh, -c, "echo upstream connected; sleep 1d"]}
EOF
kubectl -n mx-mesh wait --for=condition=Ready pod/gateway --timeout=180s
KUBEDRILL_SETUP
