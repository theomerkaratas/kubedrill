source /questions/_shared/learn.sh
check "The selector matches the Pods" is drtrt32 service/billing '{.spec.selector.app}' 'billing'
