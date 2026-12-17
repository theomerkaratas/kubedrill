source /questions/_shared/exam.sh
eq "CPU 75" ux-search hpa/indexer '{.spec.metrics[?(@.resource.name=="cpu")].resource.target.averageUtilization}' 75
eq "Memory 80" ux-search hpa/indexer '{.spec.metrics[?(@.resource.name=="memory")].resource.target.averageUtilization}' 80
