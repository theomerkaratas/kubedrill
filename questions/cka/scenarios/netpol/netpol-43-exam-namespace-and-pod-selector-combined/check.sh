source /questions/_shared/exam.sh
eq "Namespace selector" npx-db netpol/from-reporter '{.spec.ingress[0].from[0].namespaceSelector.matchLabels.env}' prod
eq "Pod selector in the same item (AND)" npx-db netpol/from-reporter '{.spec.ingress[0].from[0].podSelector.matchLabels.role}' reporter
eq "No second item (that would be OR)" npx-db netpol/from-reporter '{.spec.ingress[0].from[1]}' ''
