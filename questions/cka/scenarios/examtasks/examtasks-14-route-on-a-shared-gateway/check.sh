source /questions/_shared/constraint.sh
eq "bookings attaches to Gateway public" travel httproute/bookings '{.spec.parentRefs[0].name}' public
eq "Host travel.example.test" travel httproute/bookings '{.spec.hostnames[0]}' travel.example.test
eq "Path /bookings" travel httproute/bookings '{.spec.rules[0].matches[0].path.value}' /bookings
eq "Backend Service bookings" travel httproute/bookings '{.spec.rules[0].backendRefs[0].name}' bookings
eq "Backend port 8080" travel httproute/bookings '{.spec.rules[0].backendRefs[0].port}' 8080
frozen "Gateway public was not touched" t14 gateway/public travel '{.metadata.uid} {.spec}'
