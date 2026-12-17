source /questions/_shared/learn.sh
check "Request is 32Mi" is dradn16 limitrange/small '{.spec.limits[0].defaultRequest.memory}' '32Mi'
check "Limit is 64Mi" is dradn16 limitrange/small '{.spec.limits[0].default.memory}' '64Mi'
