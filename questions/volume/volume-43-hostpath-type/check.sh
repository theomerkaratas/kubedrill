source /questions/_shared/exam.sh
eq "type is Directory" volume-43 pod/peek '{.spec.volumes[?(@.name=="h")].hostPath.type}' Directory
eq "Mounted read-only" volume-43 pod/peek '{.spec.containers[0].volumeMounts[?(@.name=="h")].readOnly}' true
