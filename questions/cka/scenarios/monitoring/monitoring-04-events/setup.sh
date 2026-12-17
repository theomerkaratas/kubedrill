source /questions/_shared/learn.sh
fresh_ns mo04
fresh_dir /course/mo04
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: reports, namespace: mo04}
spec:
  volumes: [{name: cfg, configMap: {name: reports-config}}]
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      volumeMounts: [{name: cfg, mountPath: /cfg}]
EOF
