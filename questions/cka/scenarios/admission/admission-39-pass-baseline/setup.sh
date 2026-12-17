source /questions/_shared/exam.sh
fresh_ns admission-39
fresh_dir /course/admission/39
kubectl label namespace admission-39 pod-security.kubernetes.io/enforce=baseline
printf 'apiVersion: v1\nkind: Pod\nmetadata:\n  name: tool\n  namespace: admission-39\nspec:\n  hostPID: true\n  containers:\n    - name: web\n      image: nginx:1.27-alpine\n' | put /course/admission/39/pod.yaml
