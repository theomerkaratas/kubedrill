source /questions/_shared/volumes.sh
claim() { kubectl -n vol-blog get deployment blog -o jsonpath='{.spec.template.spec.volumes[*].persistentVolumeClaim.claimName}' | grep -qw blog-content; }
check "Deployment blog uses the claim blog-content" claim
check "The volume is mounted at /usr/share/nginx/html" is vol-blog deployment/blog '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' /usr/share/nginx/html
check "PVC blog-content is Bound" bound vol-blog blog-content
check "The Deployment is rolled out" rolled_out vol-blog deployment/blog
