source /questions/_shared/exam.sh
eq "maxUnavailable is 0" g-cart deploy/cart '{.spec.strategy.rollingUpdate.maxUnavailable}' 0
eq "maxSurge is 2" g-cart deploy/cart '{.spec.strategy.rollingUpdate.maxSurge}' 2
eq "The budget allows 1 disruption" g-cart pdb/cart '{.spec.maxUnavailable}' 1
eq "The budget selects app=cart" g-cart pdb/cart '{.spec.selector.matchLabels.app}' cart
