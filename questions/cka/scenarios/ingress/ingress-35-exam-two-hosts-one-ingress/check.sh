source /questions/_shared/exam.sh
like "alpha" ix-brand ingress/brands '{.spec.rules[?(@.host=="alpha.example.com")].http.paths[0].backend.service.name}' '^alpha$'
like "beta" ix-brand ingress/brands '{.spec.rules[?(@.host=="beta.example.com")].http.paths[0].backend.service.name}' '^beta$'
