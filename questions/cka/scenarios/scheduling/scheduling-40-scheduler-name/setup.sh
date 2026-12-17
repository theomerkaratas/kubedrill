source /questions/_shared/exam.sh
fresh_ns scheduling-40
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: orphan, namespace: scheduling-40}
spec:
  schedulerName: turbo-scheduler
  terminationGracePeriodSeconds: 1
  containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
