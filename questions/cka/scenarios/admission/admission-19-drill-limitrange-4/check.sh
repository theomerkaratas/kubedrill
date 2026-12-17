source /questions/_shared/learn.sh
check "Request is 96Mi" is dradn19 limitrange/api '{.spec.limits[0].defaultRequest.memory}' '96Mi'
check "Limit is 192Mi" is dradn19 limitrange/api '{.spec.limits[0].default.memory}' '192Mi'
