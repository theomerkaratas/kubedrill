source /questions/_shared/exam.sh
eq "From Namespace observability" netpol-55 netpol/scrape '{.spec.ingress[0].from[0].namespaceSelector.matchLabels.kubernetes\.io/metadata\.name}' observability
eq "Port 9100" netpol-55 netpol/scrape '{.spec.ingress[0].ports[0].port}' 9100
