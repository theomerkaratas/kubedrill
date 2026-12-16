source /questions/_shared/learn.sh
check "Service web is a NodePort" is sv02 service/web '{.spec.type}' NodePort
check "The node port is 30741" is sv02 service/web '{.spec.ports[0].nodePort}' 30741
check "It selects app=web" is sv02 service/web '{.spec.selector.app}' web
