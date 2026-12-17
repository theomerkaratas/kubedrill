source /questions/_shared/exam.sh
eq "maxSkew 1" sx-web deployment/edge '{.spec.template.spec.topologySpreadConstraints[0].maxSkew}' 1
eq "Schedules anyway" sx-web deployment/edge '{.spec.template.spec.topologySpreadConstraints[0].whenUnsatisfiable}' ScheduleAnyway
eq "Selects app=edge" sx-web deployment/edge '{.spec.template.spec.topologySpreadConstraints[0].labelSelector.matchLabels.app}' edge
