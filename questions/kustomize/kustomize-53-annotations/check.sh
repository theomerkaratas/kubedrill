source /questions/_shared/learn.sh
check "The Deployment is annotated" is kx53 deployment/web '{.metadata.annotations.owner}' 'payments'
