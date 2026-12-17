source /questions/_shared/exam.sh
eq "The selector of the Service is unchanged" k-relay svc/relay-svc '{.spec.selector.app}' relay
eq "The port of the Service is unchanged" k-relay svc/relay-svc '{.spec.ports[0].port}' 80
soon "relay-client gets a response" 'kubectl -n k-relay exec relay-client -- wget -qO- -T 3 http://relay-svc | grep -qi nginx'
