source /questions/_shared/exam.sh
eq "It selects tier=cache" netpol-59 netpol/cache-guard '{.spec.podSelector.matchLabels.tier}' cache
eq "The Pod keeps its label" netpol-59 pod/cache '{.metadata.labels.tier}' cache
