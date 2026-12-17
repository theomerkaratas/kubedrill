source /questions/_shared/learn.sh
check "Request is 64Mi" is dradn17 limitrange/web '{.spec.limits[0].defaultRequest.memory}' '64Mi'
check "Limit is 128Mi" is dradn17 limitrange/web '{.spec.limits[0].default.memory}' '128Mi'
