is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

name=$(kubectl -n k-theme get deployment theme -o jsonpath='{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}' 2>/dev/null)
hashed() { [[ $name =~ ^theme-config-[a-z0-9]+$ ]]; }
check "The Deployment references theme-config with a hash suffix" hashed
check "COLOR is blue" is k-theme "configmap/${name:-missing}" '{.data.COLOR}' blue
check "MODE is dark" is k-theme "configmap/${name:-missing}" '{.data.MODE}' dark
