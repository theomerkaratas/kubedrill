source /questions/_shared/exam.sh
run "The overlay exists" 'kubectl kustomize /course/sim-e/9/production >/dev/null'
run "The base is unchanged" 'grep -q "replicas: 1" /course/sim-e/9/base/deployment.yaml && ! grep -q production /course/sim-e/9/base/deployment.yaml'
eq "4 replicas are ready in e-production" e-production deploy/landing '{.status.readyReplicas}' 4
eq "The Deployment is labelled tier=production" e-production deploy/landing '{.metadata.labels.tier}' production
