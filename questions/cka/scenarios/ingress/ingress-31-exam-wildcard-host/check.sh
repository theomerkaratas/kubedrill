source /questions/_shared/exam.sh
eq "Wildcard host" ix-tenants ingress/tenants '{.spec.rules[0].host}' '*.apps.example.com'
eq "Backend" ix-tenants ingress/tenants '{.spec.rules[0].http.paths[0].backend.service.name}' tenant-router
