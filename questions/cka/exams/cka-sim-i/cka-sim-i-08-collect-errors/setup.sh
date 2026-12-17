source /questions/_shared/exam.sh
fresh_ns i-import
fresh_dir /course/sim-i/8
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: importer, namespace: i-import}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: importer
      image: busybox:1.36
      command: [sh, -c, 'echo "INFO batch started"; echo "ERROR row 17 has no id"; echo "WARN retrying after ERROR"; echo "ERROR row 41 duplicate key"; echo "INFO 940 rows done"; echo "ERROR row 88 bad date"; sleep infinity']
YAML
kubectl -n i-import wait --for=condition=Ready pod/importer --timeout=180s
