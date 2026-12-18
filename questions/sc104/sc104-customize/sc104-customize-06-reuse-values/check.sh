source /questions/_shared/exam.sh
eq "The Deployment has 2 replicas" sc104-customize-6 deploy/web-hello '{.spec.replicas}' 2
eq "The message is still blue" sc104-customize-6 configmap/web-hello '{.data.message}' blue
run "The release is at revision 2" '[ "$(helm list -n sc104-customize-6 --filter "^web$" | awk "NR==2{print \$3}")" = 2 ]'
