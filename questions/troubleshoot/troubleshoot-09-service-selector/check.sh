source /questions/_shared/troubleshoot.sh
check "The Service selects app=cart" is ts-cart service/cart '{.spec.selector.app}' cart
check "http://cart answers from inside the Namespace" reaches ts-cart http://cart
