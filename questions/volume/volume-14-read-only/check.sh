source /questions/_shared/learn.sh
check "The mount is read-only" is vo14 pod/app '{.spec.containers[0].volumeMounts[?(@.name=="data")].readOnly}' 'true'
