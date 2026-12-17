source /questions/_shared/learn.sh
check "owner is growth" is drcrd24 queues.drcrd24.drill.io/emails '{.spec.owner}' 'growth'
