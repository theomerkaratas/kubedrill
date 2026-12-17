source /questions/_shared/exam.sh
fresh_dir /course/crd/38
for k in Alpha Bravo; do l=$(echo $k | tr A-Z a-z); kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: ${l}s.c38.kubedrill.io}
spec:
  group: c38.kubedrill.io
  scope: Namespaced
  names: {kind: $k, plural: ${l}s, singular: $l}
  versions: [{name: v1, served: true, storage: true, schema: {openAPIV3Schema: {type: object}}}]
YAML
done
