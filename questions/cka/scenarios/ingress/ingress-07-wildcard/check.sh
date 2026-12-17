source /questions/_shared/learn.sh
check "Host is *.customers.example.com" is ig07 ingress/tenants '{.spec.rules[0].host}' '*.customers.example.com'
check "Backend is tenant-app" is ig07 ingress/tenants '{.spec.rules[0].http.paths[0].backend.service.name}' tenant-app
