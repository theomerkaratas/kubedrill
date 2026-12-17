source /questions/_shared/learn.sh
check "Request is 48Mi" is dradn20 limitrange/jobs '{.spec.limits[0].defaultRequest.memory}' '48Mi'
check "Limit is 80Mi" is dradn20 limitrange/jobs '{.spec.limits[0].default.memory}' '80Mi'
