source /questions/_shared/exam.sh
eq "Start of the range" npx-media netpol/stream-ports '{.spec.ingress[0].ports[0].port}' 30100
eq "End of the range" npx-media netpol/stream-ports '{.spec.ingress[0].ports[0].endPort}' 30200
eq "Single entry" npx-media netpol/stream-ports '{.spec.ingress[0].ports[1]}' ''
