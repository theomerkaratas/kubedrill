is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

hashed() {
  local cm
  cm=$(kubectl -n k-landing get deployment landing -o jsonpath='{.spec.template.spec.volumes[0].configMap.name}') &&
  [[ $cm == landing-page-* ]] && kubectl -n k-landing get configmap "$cm"
}
check "The Deployment mounts a generated ConfigMap with a hash suffix" hashed
check "The Pod is running" kubectl -n k-landing rollout status deployment/landing --timeout=60s
served() { kubectl -n k-landing exec deploy/landing -- cat /usr/share/nginx/html/index.html | grep -q "We launch on Friday"; }
check "The Pod serves index.html from the ConfigMap" served
