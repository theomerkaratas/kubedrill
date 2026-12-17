source /questions/_shared/learn.sh
check "Request is 128Mi" is dradn18 limitrange/batch '{.spec.limits[0].defaultRequest.memory}' '128Mi'
check "Limit is 256Mi" is dradn18 limitrange/batch '{.spec.limits[0].default.memory}' '256Mi'
