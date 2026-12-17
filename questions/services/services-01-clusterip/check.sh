source /questions/_shared/learn.sh
check "Service web listens on 8080" is sv01 service/web '{.spec.ports[0].port}' 8080
check "It forwards to port 80" is sv01 service/web '{.spec.ports[0].targetPort}' 80
check "It selects the Pods of the Deployment" is sv01 service/web '{.spec.selector.app}' web
