source /questions/_shared/learn.sh
check "Service legacy exists" kubectl -n sv11 get service legacy
check "The EndpointSlice belongs to it" is sv11 endpointslice/legacy-1 '{.metadata.labels.kubernetes\.io/service-name}' 'legacy'
check "It points at 10.50.0.9" is sv11 endpointslice/legacy-1 '{.endpoints[0].addresses[0]}' '10.50.0.9'
