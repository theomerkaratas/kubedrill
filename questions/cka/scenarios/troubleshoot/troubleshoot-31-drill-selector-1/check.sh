source /questions/_shared/learn.sh
check "The selector matches the Pods" is drtrt31 service/orders '{.spec.selector.app}' 'orders'
