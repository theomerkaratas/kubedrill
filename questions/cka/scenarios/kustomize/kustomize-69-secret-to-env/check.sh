source /questions/_shared/learn.sh
ref() { local n; n=$(kubectl -n kz69 get deploy web -o jsonpath='{.spec.template.spec.containers[0].envFrom[0].secretRef.name}'); [[ "$n" == db-* ]] && [ "$(kubectl -n kz69 get secret "$n" -o jsonpath='{.data.PASSWORD}' | base64 -d)" = practice-only ]; }
check "web loads the generated Secret" ref
