source /questions/_shared/exam.sh
eq "CronJob nightly exists with its schedule" ckad-deprecated-api cronjob/nightly '{.spec.schedule}' '0 2 * * *'
eq "Ingress docs has the host" ckad-deprecated-api ingress/docs '{.spec.rules[0].host}' docs.example.com
eq "Ingress path is /docs" ckad-deprecated-api ingress/docs '{.spec.rules[0].http.paths[0].path}' /docs
eq "The path has a pathType" ckad-deprecated-api ingress/docs '{.spec.rules[0].http.paths[0].pathType}' Prefix
eq "Backend Service is docs" ckad-deprecated-api ingress/docs '{.spec.rules[0].http.paths[0].backend.service.name}' docs
eq "Backend port is 80" ckad-deprecated-api ingress/docs '{.spec.rules[0].http.paths[0].backend.service.port.number}' 80
run "The files use the current API versions" 'grep -q "apiVersion: batch/v1$" /course/ckad/deprecated-api/cronjob.yaml && grep -q "apiVersion: networking.k8s.io/v1$" /course/ckad/deprecated-api/ingress.yaml'
