source /questions/_shared/exam.sh
kubectl -n crd-45 patch lease42s.c45.kubedrill.io orphan --type=merge -p '{"metadata":{"finalizers":null}}' 2>/dev/null || true
fresh_ns crd-45
kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: lease42s.c45.kubedrill.io}
spec:
  group: c45.kubedrill.io
  scope: Namespaced
  names: {kind: Lease42, plural: lease42s, singular: lease42}
  versions: [{name: v1, served: true, storage: true, schema: {openAPIV3Schema: {type: object}}}]
YAML
kubectl wait --for=condition=Established crd/lease42s.c45.kubedrill.io --timeout=60s
sleep 3
printf 'apiVersion: c45.kubedrill.io/v1\nkind: Lease42\nmetadata:\n  name: orphan\n  namespace: crd-45\n  finalizers: [kubedrill.io/gone]\n' | kubectl apply -f -
kubectl -n crd-45 delete lease42s.c45.kubedrill.io orphan --wait=false
