source /questions/_shared/exam.sh
fresh_ns g-backend
fresh_dir /course/sim-g/8
kubectl -n g-backend create deployment payments-worker --image=nginx:1.27-alpine --replicas=2
kubectl -n g-backend set resources deployment payments-worker --requests=memory=64Mi
put /course/sim-g/8/hpa.yaml <<'YAML'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: # TODO
  namespace: g-backend
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: # TODO
  minReplicas: 1
  maxReplicas: 1
  metrics:
    - type: Resource
      resource:
        name: cpu # TODO
        target: {} # TODO
YAML
