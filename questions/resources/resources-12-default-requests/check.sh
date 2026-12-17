source /questions/_shared/exam.sh
eq "Default request 48Mi" resources-12 limitrange/defaults '{.spec.limits[0].defaultRequest.memory}' 48Mi
eq "Default limit 192Mi" resources-12 limitrange/defaults '{.spec.limits[0].default.memory}' 192Mi
