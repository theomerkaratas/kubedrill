is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "objects.txt contains the Deployment" on "$CONTROLPLANE" 'grep -qx deployment.apps/inspect-web /course/k39/objects.txt'
check "objects.txt contains the Service" on "$CONTROLPLANE" 'grep -qx service/inspect-web /course/k39/objects.txt'
check "objects.txt contains nothing else from the Namespace" on "$CONTROLPLANE" 'f=/course/k39/objects.txt; test -s $f && ! grep -q unrelated $f && [ "$(grep -c . $f)" = 3 ]'
named() {
  local cm
  cm=$(kubectl -n k-inspect get configmap -o name | grep '^configmap/inspect-config-' | cut -d/ -f2) && [ -n "$cm" ] &&
  on "$CONTROLPLANE" "[ \"\$(tr -d '[:space:]' < /course/k39/configmap.txt)\" = '$cm' ]"
}
check "configmap.txt contains the generated name" named
