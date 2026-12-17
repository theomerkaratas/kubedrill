source /questions/_shared/constraint.sh
fresh_ns notes-staging
fresh_ns notes-prod
fresh_dir /course/exam-tasks/10
put /course/exam-tasks/10/base/kustomization.yaml <<'YAML'
resources:
  - deployment.yaml
YAML
put /course/exam-tasks/10/base/deployment.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: notes
spec:
  replicas: 1
  selector:
    matchLabels: {app: notes}
  template:
    metadata:
      labels: {app: notes}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
YAML
for env in staging prod; do
  put /course/exam-tasks/10/$env/kustomization.yaml <<YAML
namespace: notes-$env
resources:
  - ../base
YAML
  kubectl apply -k /course/exam-tasks/10/$env
done
on "$CONTROLPLANE" "mkdir -p /var/lib/kubedrill/frozen && cat /course/exam-tasks/10/base/* | md5sum > /var/lib/kubedrill/frozen/t10"
