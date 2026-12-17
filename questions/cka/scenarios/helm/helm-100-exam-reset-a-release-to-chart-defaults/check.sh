source /questions/_shared/exam.sh
eq "Default message" hx-reset configmap/sandbox-hello '{.data.message}' hello
eq "Default replicas" hx-reset deployment/sandbox-hello '{.spec.replicas}' 1
run "No user-supplied values remain" '[ "$(helm get values sandbox -n hx-reset -o json)" = "{}" ] || [ "$(helm get values sandbox -n hx-reset -o json)" = null ]'
