source /questions/_shared/exam.sh
eq "node01 is Ready" default node/node01 '{.status.conditions[?(@.type=="Ready")].status}' True
eq "node01 is labelled disk=fast" default node/node01 '{.metadata.labels.disk}' fast
eq "scanner is pinned by the label" team-draco deploy/scanner '{.spec.template.spec.nodeSelector.disk}' fast
eq "2 replicas are ready" team-draco deploy/scanner '{.status.readyReplicas}' 2
