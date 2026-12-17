source /questions/_shared/learn.sh
check "The selector matches the Pods" is drtrt33 service/catalog '{.spec.selector.app}' 'catalog'
