source /questions/_shared/exam.sh
soon "The claim is bound" '[ "$(kubectl -n vx-blog get pvc blog-data -o jsonpath={.status.phase})" = Bound ]'
eq "Mounted at the right path" vx-blog deployment/blog '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' /usr/share/nginx/html
up "blog is ready" vx-blog deployment/blog
