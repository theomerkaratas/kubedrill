source /questions/_shared/exam.sh
eq "Limit is 160Mi" resources-11 deploy/cruncher '{.spec.template.spec.containers[0].resources.limits.memory}' 160Mi
up "cruncher is ready" resources-11 deploy/cruncher
