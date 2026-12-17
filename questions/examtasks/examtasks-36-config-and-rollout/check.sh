source /questions/_shared/exam.sh
eq "ConfigMap is updated" examtasks-36 configmap/greeter-conf '{.data.GREETING}' bonjour
soon "The running Pod uses it" '[ "$(kubectl -n examtasks-36 exec deploy/greeter -- printenv GREETING)" = bonjour ]'
