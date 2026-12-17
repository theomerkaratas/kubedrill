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

fresh_ns j-caching
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: store-cache, namespace: j-caching}
spec:
  serviceName: store-cache
  replicas: 1
  selector: {matchLabels: {app: store-cache}}
  template:
    metadata: {labels: {app: store-cache}}
    spec:
      terminationGracePeriodSeconds: 1
      containers: [{name: cache, image: "nginx:1.27-alpine"}]
YAML
