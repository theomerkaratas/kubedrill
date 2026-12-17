source /questions/_shared/learn.sh
check "defaultMode is 0400" is cf14 pod/app '{.spec.volumes[?(@.name=="keys")].secret.defaultMode}' '256'
