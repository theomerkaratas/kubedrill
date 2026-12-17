source /questions/_shared/exam.sh
eq "Allows role=relay" npx-mail netpol/smtp-in '{.spec.ingress[0].from[0].podSelector.matchLabels}' '{"role":"relay"}'
eq "Still applies to app=smtp" npx-mail netpol/smtp-in '{.spec.podSelector.matchLabels.app}' smtp
