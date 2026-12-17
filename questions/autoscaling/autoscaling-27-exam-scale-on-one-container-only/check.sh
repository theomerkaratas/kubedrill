source /questions/_shared/exam.sh
eq "Type" ux-mesh hpa/catalog '{.spec.metrics[0].type}' ContainerResource
eq "Container" ux-mesh hpa/catalog '{.spec.metrics[0].containerResource.container}' web
eq "60%" ux-mesh hpa/catalog '{.spec.metrics[0].containerResource.target.averageUtilization}' 60
