source /questions/_shared/learn.sh
check "The package hello-0.2.0.tgz exists" on "$CONTROLPLANE" 'test -f /course/h50/hello-0.2.0.tgz'
info() { helm list -n h50 --filter '^ship$' -o json | grep -q "$1"; }
check "Release ship uses chart version 0.2.0" info '"chart":"hello-0.2.0"'
check "Release ship reports app version 2.0" info '"app_version":"2.0"'
