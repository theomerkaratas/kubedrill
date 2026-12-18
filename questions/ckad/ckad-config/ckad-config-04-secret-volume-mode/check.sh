source /questions/_shared/exam.sh
soon "The Pod is running" '[ "$(kubectl -n ckad-secret-volume-mode get pod signer -o jsonpath="{.status.phase}")" = Running ]'
eq "defaultMode is 0400 (256)" ckad-secret-volume-mode pod/signer '{.spec.volumes[?(@.secret.secretName=="signing-key")].secret.defaultMode}' 256
soon "key.pem has the mode 400" '[ "$(kubectl -n ckad-secret-volume-mode exec signer -- stat -L -c %a /etc/keys/key.pem)" = 400 ]'
