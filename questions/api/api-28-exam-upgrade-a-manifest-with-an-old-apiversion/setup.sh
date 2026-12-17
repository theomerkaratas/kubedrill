source /questions/_shared/exam.sh
fresh_ns px-scale
fresh_dir /course/api-28
node_sh <<'KUBEDRILL_SETUP'
cat > /course/api-28/hpa.yaml <<'EOF'
apiVersion: autoscaling/v2beta1
kind: HorizontalPodAutoscaler
metadata:
  name: web
  namespace: px-scale
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: web}
  minReplicas: 2
  maxReplicas: 5
  metrics:
    - type: Resource
      resource:
        name: cpu
        targetAverageUtilization: 70
EOF
KUBEDRILL_SETUP
