source /questions/_shared/exam.sh
eq "QoS class" ox-qos pod/ledger '{.status.qosClass}' Guaranteed
eq "CPU" ox-qos pod/ledger '{.spec.containers[0].resources.limits.cpu}' 100m
