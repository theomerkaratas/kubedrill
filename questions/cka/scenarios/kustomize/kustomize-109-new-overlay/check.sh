source /questions/_shared/exam.sh
up "web-stg is running" kustomize-109 deploy/web-stg
run "The overlay uses the base" 'grep -q base /course/kustomize/109/app/overlays/staging/kustomization.yaml'
