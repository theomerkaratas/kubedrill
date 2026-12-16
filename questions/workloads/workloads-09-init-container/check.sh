source /questions/_shared/learn.sh
check "The Pod has an init container named prepare" is wl09 pod/site '{.spec.initContainers[0].name}' prepare
serves() { [ "$(kubectl -n wl09 exec site -c web -- cat /usr/share/nginx/html/index.html)" = hello ]; }
check "nginx sees index.html with the content hello" serves
