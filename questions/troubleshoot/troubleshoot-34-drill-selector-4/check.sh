source /questions/_shared/learn.sh
check "The selector matches the Pods" is drtrt34 service/users '{.spec.selector.app}' 'users'
