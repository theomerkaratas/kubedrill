source /questions/_shared/exam.sh
R=httproutes.gateway.networking.k8s.io/catalog-route
H='{.spec.rules[?(/course/sim-l/13.matches[0].headers)]'
eq "Attached to front-gw" l-catalog $R '{.spec.parentRefs[0].name}' front-gw
eq "in Namespace l-front-gw" l-catalog $R '{.spec.parentRefs[0].namespace}' l-front-gw
eq "Header name" l-catalog $R "$H.matches[0].headers[0].name}" X-Release
eq "Header value" l-catalog $R "$H.matches[0].headers[0].value}" canary
eq "The header goes to catalog-canary" l-catalog $R "$H.backendRefs[0].name}" catalog-canary
like "Other traffic goes to catalog" l-catalog $R '{.spec.rules[*].backendRefs[*].name}' '(^| )catalog( |$)'
