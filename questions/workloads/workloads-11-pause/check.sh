source /questions/_shared/learn.sh
check "The Deployment is paused" is wl11 deployment/web '{.spec.paused}' 'true'
