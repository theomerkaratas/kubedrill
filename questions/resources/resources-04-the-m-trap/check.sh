source /questions/_shared/exam.sh
R='{.spec.template.spec.containers[0].resources'
eq "CPU request is half a core" catalog deploy/search "$R.requests.cpu}" 500m
eq "Memory request is 128 mebibytes" catalog deploy/search "$R.requests.memory}" 128Mi
eq "CPU limit is one core" catalog deploy/search "$R.limits.cpu}" 1
eq "Memory limit is 256 mebibytes" catalog deploy/search "$R.limits.memory}" 256Mi
up "The Pod is running" catalog deploy/search
