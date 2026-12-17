source /questions/_shared/constraint.sh
eq "Deployment gateway still wants 4 replicas" payments-eu deploy/gateway '{.spec.replicas}' 4
up "All 4 replicas are running" payments-eu deploy/gateway
frozen "The ResourceQuota was not touched" t04 resourcequota/team-quota payments-eu '{.metadata.uid} {.spec}'
