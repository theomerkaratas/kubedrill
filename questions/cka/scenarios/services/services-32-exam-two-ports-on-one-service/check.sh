source /questions/_shared/exam.sh
eq "web" dx-obs service/collector '{.spec.ports[?(@.name=="web")].port}' 80
eq "metrics" dx-obs service/collector '{.spec.ports[?(@.name=="metrics")].port}' 9100
