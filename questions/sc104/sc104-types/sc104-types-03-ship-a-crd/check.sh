source /questions/_shared/exam.sh
run "The CRD is in crds/" 'test -f /course/sc104/types/3/hello/crds/widget-crd.yaml && ! test -e /course/sc104/types/3/hello/templates/widget-crd.yaml'
run "It is not rendered as a template" 'out=$(helm template web /course/sc104/types/3/hello) && ! grep -q CustomResourceDefinition <<<"$out"'
run "It is included with --include-crds" 'helm template web /course/sc104/types/3/hello --include-crds | grep -q "name: widgets.sc104.kubedrill.io"'
