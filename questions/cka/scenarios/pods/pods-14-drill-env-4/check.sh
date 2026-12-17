source /questions/_shared/learn.sh
check "LANG_CODE is tr" is drpos14 pod/ui '{.spec.containers[0].env[0].value}' 'tr'
