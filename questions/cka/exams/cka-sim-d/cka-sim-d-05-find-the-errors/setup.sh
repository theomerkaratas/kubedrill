source /questions/_shared/exam.sh
fresh_ns d-pay
fresh_dir /course/sim-d/5
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: checkout, namespace: d-pay}
spec:
  terminationGracePeriodSeconds: 2
  containers:
    - name: web
      image: busybox:1.36
      command: [sh, -c, 'echo "INFO web started"; sleep infinity']
    - name: gateway
      image: busybox:1.36
      command: [sh, -c, 'echo "INFO gateway started"; echo "ERROR payment 4411 declined by provider"; echo "INFO retrying"; echo "ERROR payment 4412 timed out"; sleep infinity']
    - name: cache
      image: busybox:1.36
      command: [sh, -c, 'echo "INFO cache warm"; sleep infinity']
YAML
