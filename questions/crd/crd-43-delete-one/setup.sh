source /questions/_shared/exam.sh
fresh_ns crd-43
kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: widgets.c43.kubedrill.io}
spec:
  group: c43.kubedrill.io
  scope: Namespaced
  names: {kind: Widget, plural: widgets, singular: widget}
  versions: [{name: v1, served: true, storage: true, schema: {openAPIV3Schema: {type: object}}}]
YAML
kubectl wait --for=condition=Established crd/widgets.c43.kubedrill.io --timeout=60s
for w in obsolete current; do printf 'apiVersion: c43.kubedrill.io/v1\nkind: Widget\nmetadata: {name: %s, namespace: crd-43}\n' $w | kubectl apply -f -; done
