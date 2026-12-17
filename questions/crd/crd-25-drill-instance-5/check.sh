source /questions/_shared/learn.sh
check "owner is sre" is drcrd25 tickets.drcrd25.drill.io/outage '{.spec.owner}' 'sre'
