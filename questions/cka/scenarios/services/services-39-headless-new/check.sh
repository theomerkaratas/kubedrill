source /questions/_shared/exam.sh
eq "Headless" services-39 svc/peers '{.spec.clusterIP}' None
eq "Selects app=peer" services-39 svc/peers '{.spec.selector.app}' peer
