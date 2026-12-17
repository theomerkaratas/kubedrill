source /questions/_shared/exam.sh
fresh_ns scheduling-39
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: launch, namespace: scheduling-39}
spec:
  schedulingGates: [{name: kubedrill.io/approval}]
  containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
