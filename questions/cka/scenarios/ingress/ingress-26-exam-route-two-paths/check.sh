source /questions/_shared/exam.sh
like "/images goes to images" ix-media ingress/media '{.spec.rules[*].http.paths[?(@.path=="/images")].backend.service.name}' '^images$'
like "/videos goes to port 8080" ix-media ingress/media '{.spec.rules[*].http.paths[?(@.path=="/videos")].backend.service.port.number}' '^8080$'
