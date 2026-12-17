source /questions/_shared/constraint.sh
eq "Attached to Gateway edge" hard-traffic httproute/search '{.spec.parentRefs[0].name}' edge
eq "Host search.example.test" hard-traffic httproute/search '{.spec.hostnames[0]}' search.example.test
eq "The first rule matches the header" hard-traffic httproute/search '{.spec.rules[0].matches[0].headers[0].name}={.spec.rules[0].matches[0].headers[0].value}' x-preview=true
eq "Header traffic goes only to search-next" hard-traffic httproute/search '{.spec.rules[0].backendRefs[*].name}' search-next
eq "90 to search-stable" hard-traffic httproute/search '{.spec.rules[1].backendRefs[?(@.name=="search-stable")].weight}' 90
eq "10 to search-next" hard-traffic httproute/search '{.spec.rules[1].backendRefs[?(@.name=="search-next")].weight}' 10
