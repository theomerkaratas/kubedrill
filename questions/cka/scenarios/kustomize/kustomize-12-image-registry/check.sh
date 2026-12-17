is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The Deployment uses the image from public.ecr.aws" is k-mirror deployment/mirror-web '{.spec.template.spec.containers[0].image}' public.ecr.aws/nginx/nginx:1.27-alpine
check "The overlay uses the images field" on "$CONTROLPLANE" 'f=/course/k12/overlays/prod/kustomization.yaml; grep -q "^images:" $f && grep -q "newName:" $f && ! grep -q "^patch" $f'
base() { on "$CONTROLPLANE" 'grep -q "image: nginx:1.25-alpine" /course/k12/base/deployment.yaml' && is k-mirror deployment/mirror-web '{.spec.template.spec.containers[0].image}' public.ecr.aws/nginx/nginx:1.27-alpine; }
check "It was changed without modifying the base" base
