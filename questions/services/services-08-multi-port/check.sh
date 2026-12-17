source /questions/_shared/learn.sh
check "Port http is 80" is sv08 service/web '{.spec.ports[?(@.name=="http")].port}' 80
check "Port metrics is 9090" is sv08 service/web '{.spec.ports[?(@.name=="metrics")].port}' 9090
check "It selects app=web" is sv08 service/web '{.spec.selector.app}' web
