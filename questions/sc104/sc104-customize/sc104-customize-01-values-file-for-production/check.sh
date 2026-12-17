source /questions/_shared/exam.sh
run "prod.yaml sets both values" 'grep -q "replicas: *3" /course/sc104/customize/1/prod.yaml && grep -q "message: .*production" /course/sc104/customize/1/prod.yaml'
eq "The Deployment has 3 replicas" sc104-customize deploy/web-hello '{.spec.replicas}' 3
eq "The ConfigMap says production" sc104-customize configmap/web-hello '{.data.message}' production
run "The chart defaults are untouched" 'grep -qx "replicas: 1" /course/sc104/customize/1/hello/values.yaml && grep -qx "message: hello" /course/sc104/customize/1/hello/values.yaml'
