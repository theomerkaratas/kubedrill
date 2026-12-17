source /questions/_shared/learn.sh
check "owner is finance" is drcrd23 reports.drcrd23.drill.io/weekly '{.spec.owner}' 'finance'
