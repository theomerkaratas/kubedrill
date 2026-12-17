source /questions/_shared/exam.sh
R='{.spec.containers[0].resources'
eq "CPU request is a quarter of a core" units pod/cache "$R.requests.cpu}" 250m
eq "Memory request is 128 mebibytes" units pod/cache "$R.requests.memory}" 128Mi
eq "CPU limit is half a core" units pod/cache "$R.limits.cpu}" 500m
eq "Memory limit is 256 mebibytes" units pod/cache "$R.limits.memory}" 256Mi
check "The number of bytes is right" file_is /course/resources/1/bytes 134217728
