source /questions/_shared/exam.sh
fresh_ns admission-40
fresh_dir /course/admission/40
kubectl apply -f - <<YAML
apiVersion: v1
kind: LimitRange
metadata: {name: team-defaults, namespace: admission-40}
spec:
  limits:
    - type: Container
      default: {cpu: 300m}
YAML
kubectl -n admission-40 run plain --image=nginx:1.27-alpine
