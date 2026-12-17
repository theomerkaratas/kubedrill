source /questions/_shared/exam.sh
fresh_ns resources-10
fresh_dir /course/resources/10
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: trio, namespace: resources-10}
spec:
  nodeSelector: {kubedrill.io/nowhere: "true"}
  containers:
    - {name: a, image: "nginx:1.27-alpine", resources: {requests: {memory: 0.5Gi}}}
    - {name: b, image: "nginx:1.27-alpine", resources: {requests: {memory: 256Mi}}}
    - {name: c, image: "nginx:1.27-alpine", resources: {requests: {memory: 131072Ki}}}
YAML
