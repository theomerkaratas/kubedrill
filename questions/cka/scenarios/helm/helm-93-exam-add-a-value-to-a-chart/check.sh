source /questions/_shared/exam.sh
eq "Service port is 8080" hx-param service/catalog-hello '{.spec.ports[0].port}' 8080
run "The default is still 80" "helm template x /course/helm-93/chart | grep -q 'port: 80'"
