source /questions/_shared/exam.sh
fresh_ns examtasks-42
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: examtasks-42}
spec:
  terminationGracePeriodSeconds: 1
  initContainers:
    - name: wait
      image: busybox:1.36
      command: [sh, -c, 'until nslookup backend.examtasks-42.svc.cluster.local; do echo waiting for service backend; sleep 2; done']
  containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
