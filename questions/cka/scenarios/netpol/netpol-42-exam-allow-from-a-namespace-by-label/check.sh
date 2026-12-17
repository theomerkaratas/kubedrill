source /questions/_shared/exam.sh
eq "Applies to app=api" npx-api netpol/from-web '{.spec.podSelector.matchLabels.app}' api
eq "From Namespaces tier=web" npx-api netpol/from-web '{.spec.ingress[0].from[0].namespaceSelector.matchLabels.tier}' web
eq "Port 8080" npx-api netpol/from-web '{.spec.ingress[0].ports[0].port}' 8080
eq "Exactly one source" npx-api netpol/from-web '{.spec.ingress[*].from[*].namespaceSelector.matchLabels.tier}' web
