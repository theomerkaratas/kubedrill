source /questions/_shared/learn.sh
check "It targets Deployment web" is au06 horizontalpodautoscaler/web '{.spec.scaleTargetRef.name}' 'web'
