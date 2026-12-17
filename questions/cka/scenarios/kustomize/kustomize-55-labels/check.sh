source /questions/_shared/learn.sh
check "The Deployment is labelled" is kx55 deployment/web '{.metadata.labels.env}' 'prod'
check "The selector is unchanged" is kx55 deployment/web '{.spec.selector.matchLabels}' '{"app":"web"}'
