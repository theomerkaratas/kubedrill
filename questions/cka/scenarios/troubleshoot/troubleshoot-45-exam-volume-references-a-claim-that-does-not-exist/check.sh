source /questions/_shared/exam.sh
eq "Uses wiki-data" tx-wiki deployment/wiki '{.spec.template.spec.volumes[0].persistentVolumeClaim.claimName}' wiki-data
up "wiki is ready" tx-wiki deployment/wiki
