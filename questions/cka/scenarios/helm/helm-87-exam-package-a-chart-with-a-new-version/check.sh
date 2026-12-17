source /questions/_shared/exam.sh
run "dist/hello-1.4.0.tgz exists" 'test -f /course/helm-87/dist/hello-1.4.0.tgz'
run "The archive reports version 1.4.0" "helm show chart /course/helm-87/dist/hello-1.4.0.tgz | grep -q '^version: 1.4.0'"
