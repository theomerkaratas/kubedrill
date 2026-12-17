source /questions/_shared/learn.sh
gone() { [ -z "$(helm list -n hz65 -q)" ]; }
dgone() { ! kubectl -n hz65 get deploy app-hello; }
check "The release is gone" gone
check "Its Deployment is gone" dgone
check "ConfigMap app-hello is still there" kubectl -n hz65 get configmap app-hello
