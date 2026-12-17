source /questions/_shared/learn.sh
fresh_ns au07
fresh_dir /course/au07
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: au07}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      resources:
        requests: {cpu: 50m}
        limits: {cpu: 100m}
EOF
kubectl -n au07 wait --for=condition=Ready pod --all --timeout=180s
kubectl -n au07 get pod app -o jsonpath='{.metadata.uid}' | put /var/tmp/au07.uid
