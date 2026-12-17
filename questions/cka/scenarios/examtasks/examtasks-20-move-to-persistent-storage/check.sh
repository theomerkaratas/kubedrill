source /questions/_shared/constraint.sh
eq "The pages volume uses claim wiki-pages" wiki deploy/wiki '{.spec.template.spec.volumes[?(@.name=="pages")].persistentVolumeClaim.claimName}' wiki-pages
up "wiki is running" wiki deploy/wiki
frozen "PersistentVolumeClaim wiki-pages was not touched" t20p pvc/wiki-pages wiki '{.metadata.uid} {.spec.resources} {.spec.accessModes}'
frozen "Same Deployment, same mount path" t20d deploy/wiki wiki '{.metadata.uid} {.spec.template.spec.containers[0].volumeMounts}'
