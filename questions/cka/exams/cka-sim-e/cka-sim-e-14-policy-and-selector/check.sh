source /questions/_shared/exam.sh
N=netpol/postgres-access
eq "It applies to app=postgres" e-db $N '{.spec.podSelector.matchLabels.app}' postgres
eq "The first source selects Namespace e-backend" e-db $N '{.spec.ingress[0].from[0].namespaceSelector.matchLabels.kubernetes\.io/metadata\.name}' e-backend
eq "The same source selects role=api (AND)" e-db $N '{.spec.ingress[0].from[0].podSelector.matchLabels.role}' api
eq "There is no second source or rule" e-db $N '{.spec.ingress[0].from[1]}{.spec.ingress[1]}' ''
eq "Only port 5432" e-db $N '{.spec.ingress[*].ports[*].port}' 5432
