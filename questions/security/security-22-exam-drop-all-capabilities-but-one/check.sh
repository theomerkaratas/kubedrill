source /questions/_shared/exam.sh
eq "Drops ALL" hx-cap pod/web '{.spec.containers[0].securityContext.capabilities.drop}' '["ALL"]'
eq "Adds only NET_BIND_SERVICE" hx-cap pod/web '{.spec.containers[0].securityContext.capabilities.add}' '["NET_BIND_SERVICE"]'
