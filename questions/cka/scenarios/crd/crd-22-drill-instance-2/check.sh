source /questions/_shared/learn.sh
check "owner is web" is drcrd22 websites.drcrd22.drill.io/blog '{.spec.owner}' 'web'
