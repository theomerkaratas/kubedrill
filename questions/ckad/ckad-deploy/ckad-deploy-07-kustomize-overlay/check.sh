source /questions/_shared/exam.sh
eq "Deployment prod-app has 3 replicas" ckad-kustomize-overlay deploy/prod-app '{.spec.replicas}' 3
eq "It has the label env=prod" ckad-kustomize-overlay deploy/prod-app '{.metadata.labels.env}' prod
run "The base is unchanged" 'grep -q "replicas: 1" /course/ckad/kustomize-overlay/base/deployment.yaml && ! grep -q prod /course/ckad/kustomize-overlay/base/kustomization.yaml'
up "The Deployment is rolled out" ckad-kustomize-overlay deploy/prod-app
