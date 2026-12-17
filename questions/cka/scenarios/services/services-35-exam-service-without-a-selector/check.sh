source /questions/_shared/exam.sh
eq "No selector" dx-legacy service/mainframe '{.spec.selector}' ''
eq "The slice belongs to the Service" dx-legacy endpointslice/mainframe-1 '{.metadata.labels.kubernetes\.io/service-name}' mainframe
eq "Address" dx-legacy endpointslice/mainframe-1 '{.endpoints[0].addresses[0]}' 192.0.2.25
eq "Port" dx-legacy endpointslice/mainframe-1 '{.ports[0].port}' 8443
