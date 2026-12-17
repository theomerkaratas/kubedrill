source /questions/_shared/learn.sh
check "There is still one container" is k45 deployment/web '{.spec.template.spec.containers[*].name}' web
check "TZ=UTC was added" is k45 deployment/web '{.spec.template.spec.containers[0].env[?(@.name=="TZ")].value}' UTC
check "LANG=en survived" is k45 deployment/web '{.spec.template.spec.containers[0].env[?(@.name=="LANG")].value}' en
check "The change comes from a patch file" on "$CONTROLPLANE" 'grep -q TZ /course/k45/patch.yaml && ! grep -q TZ /course/k45/deployment.yaml'
