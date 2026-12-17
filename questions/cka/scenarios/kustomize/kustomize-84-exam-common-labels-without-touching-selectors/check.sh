source /questions/_shared/exam.sh
eq "Deployment is labelled" kx-cost deployment/web '{.metadata.labels.cost-center}' cc42
eq "Service is labelled" kx-cost service/web '{.metadata.labels.cost-center}' cc42
eq "The selector is unchanged" kx-cost deployment/web '{.spec.selector.matchLabels}' '{"app":"web"}'
