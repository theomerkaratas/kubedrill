source /questions/_shared/learn.sh
check "owner is ops" is drcrd21 backups.drcrd21.drill.io/nightly '{.spec.owner}' 'ops'
