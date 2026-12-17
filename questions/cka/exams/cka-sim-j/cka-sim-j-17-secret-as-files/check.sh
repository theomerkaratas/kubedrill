source /questions/_shared/exam.sh
eq "The Pod mounts the Secret" j-signer pod/signer '{.spec.volumes[?(/course/sim-j/17.secret)].secret.secretName}' signer-keys
like "The mount is read-only" j-signer pod/signer '{.spec.containers[0].volumeMounts[?(/course/sim-j/17.mountPath=="/etc/signer")].readOnly}' true
soon "The value is readable in the Pod" '[ "$(kubectl -n j-signer exec signer -- cat /etc/signer/token)" = kd-7741 ]'
