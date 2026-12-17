source /questions/_shared/exam.sh
fresh_ns f-api
fresh_dir /course/sim-f/10
kubectl -n f-api create deployment orders-api --image=nginx:1.27-alpine --replicas=2
put /course/sim-f/10/hpa.yaml <<'YAML'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: orders-hpa
  namespace: f-api
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: # TODO
  # TODO: replicas
  metrics: [] # TODO
YAML
