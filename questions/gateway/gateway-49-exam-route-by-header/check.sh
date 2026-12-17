source /questions/_shared/exam.sh
like "Header match goes to app-beta" gx-beta httproutes.gateway.networking.k8s.io/app '{.spec.rules[?(@.matches[0].headers[0].value=="beta")].backendRefs[0].name}' '^app-beta$'
like "The rest goes to app" gx-beta httproutes.gateway.networking.k8s.io/app '{.spec.rules[*].backendRefs[*].name}' '(^| )app( |$)'
