source /questions/_shared/exam.sh
d=/course/sc104/types/3
fresh_dir $d
learn_chart $d/hello
put $d/hello/templates/widget-crd.yaml <<'YAML'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: widgets.sc104.kubedrill.io
spec:
  group: sc104.kubedrill.io
  scope: Namespaced
  names: {kind: Widget, plural: widgets, singular: widget}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema: {type: object}
YAML
