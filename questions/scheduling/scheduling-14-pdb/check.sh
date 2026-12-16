source /questions/_shared/learn.sh
check "minAvailable is 2" is sc14 poddisruptionbudget/web '{.spec.minAvailable}' '2'
check "It selects app=web" is sc14 poddisruptionbudget/web '{.spec.selector.matchLabels.app}' 'web'
