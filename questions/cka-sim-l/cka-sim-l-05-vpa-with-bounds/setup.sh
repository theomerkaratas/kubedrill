source /questions/_shared/exam.sh
for p in verticalpodautoscalers:VerticalPodAutoscaler verticalpodautoscalercheckpoints:VerticalPodAutoscalerCheckpoint; do
  plural=${p%%:*}; kind=${p##*:}; singular=$(echo "$kind" | tr A-Z a-z)
  kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: $plural.autoscaling.k8s.io
  annotations:
    api-approved.kubernetes.io: "unapproved, minimal definition for the kubedrill lab"
spec:
  group: autoscaling.k8s.io
  scope: Namespaced
  names: {kind: $kind, plural: $plural, singular: $singular}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
YAML
  kubectl wait --for=condition=Established crd/$plural.autoscaling.k8s.io --timeout=60s
done

fresh_ns l-orders
kubectl -n l-orders create deployment orders-api --image=nginx:1.27-alpine
