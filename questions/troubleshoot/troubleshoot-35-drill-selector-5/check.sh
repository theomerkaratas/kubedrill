source /questions/_shared/learn.sh
check "The selector matches the Pods" is drtrt35 service/search '{.spec.selector.app}' 'search'
