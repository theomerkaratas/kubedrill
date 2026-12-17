source /questions/_shared/learn.sh
fresh_ns mo02
fresh_dir /course/mo02
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: importer, namespace: mo02}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: state, emptyDir: {}}]
  containers:
    - {name: app, image: "busybox:1.36", volumeMounts: [{name: state, mountPath: /state}], command: [sh, -c, 'if [ -f /state/ran ]; then echo INFO running fine; sleep 1d; else touch /state/ran; echo FATAL disk quota exceeded; exit 1; fi']}
EOF
for i in $(seq 60); do [ "$(kubectl -n mo02 get pod importer -o jsonpath='{.status.containerStatuses[0].restartCount}')" = 1 ] && break; sleep 2; done
kubectl -n mo02 wait --for=condition=Ready pod --all --timeout=180s
sleep 3
