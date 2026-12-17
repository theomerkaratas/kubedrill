source /questions/_shared/exam.sh
R='{.spec.template.spec.containers[0].resources'
eq "Memory request is 500 megabytes" billing deploy/reports "$R.requests.memory}" 500M
eq "Memory limit is 600 mebibytes" billing deploy/reports "$R.limits.memory}" 600Mi
up "Deployment reports is rolled out" billing deploy/reports
check "The difference in bytes is right" file_is /course/resources/2/difference 24288000
