source /questions/_shared/learn.sh
check "The Deployment has team=blue" is k47 deployment/web '{.metadata.labels.team}' blue
check "The Pod template has team=blue" is k47 deployment/web '{.spec.template.metadata.labels.team}' blue
check "The selector is unchanged" is k47 deployment/web '{.spec.selector.matchLabels}' '{"app":"web"}'
