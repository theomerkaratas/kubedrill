source /questions/_shared/exam.sh
eq "Max is 512Mi" admission-34 limitrange/ceiling '{.spec.limits[0].max.memory}' 512Mi
