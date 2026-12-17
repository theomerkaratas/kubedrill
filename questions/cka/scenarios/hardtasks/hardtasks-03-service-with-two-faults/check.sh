source /questions/_shared/constraint.sh
soon "shop answers on port 80 from inside the cluster" 'kubectl -n hard-webshop exec client -- wget -qO- -T 3 http://shop | grep -qi nginx'
eq "The Service still listens on port 80" hard-webshop service/shop '{.spec.ports[0].port}' 80
frozen "Deployment shop was not touched" h03 deploy/shop hard-webshop "$SAME_SPEC"
