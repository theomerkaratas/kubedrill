source /questions/_shared/exam.sh
eq "Headless" dx-peers service/peer '{.spec.clusterIP}' None
eq "Selects the Pods" dx-peers service/peer '{.spec.selector.app}' peer
