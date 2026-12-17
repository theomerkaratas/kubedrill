source /questions/_shared/learn.sh
fresh_ns mo13
fresh_dir /course/mo13
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: mo13}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: state, emptyDir: {}}]
  containers:
    - name: app
      image: busybox:1.36
      volumeMounts: [{name: state, mountPath: /state}]
      command: [sh, -c, 'echo x >> /state/runs; [ \$(wc -l < /state/runs) -ge 3 ] && sleep 1d; exit 1']
EOF
for i in $(seq 90); do [ "$(kubectl -n mo13 get pod app -o jsonpath='{.status.containerStatuses[0].restartCount}')" = 2 ] && break; sleep 2; done
kubectl -n mo13 wait --for=condition=Ready pod --all --timeout=180s
