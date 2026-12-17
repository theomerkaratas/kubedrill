source /questions/_shared/exam.sh
eq "Type" config-38 secret/ftp-login '{.type}' kubernetes.io/basic-auth
run "Username" '[ "$(kubectl -n config-38 get secret ftp-login -o jsonpath="{.data.username}" | base64 -d)" = loader ]'
