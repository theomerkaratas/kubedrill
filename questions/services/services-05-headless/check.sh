source /questions/_shared/learn.sh
check "Service web-pods is headless" is sv05 service/web-pods '{.spec.clusterIP}' None
check "It selects the web Pods" is sv05 service/web-pods '{.spec.selector.app}' web
