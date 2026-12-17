source /questions/_shared/exam.sh
eq "maxSkew 1" scheduling-38 deploy/spread '{.spec.template.spec.topologySpreadConstraints[0].maxSkew}' 1
eq "ScheduleAnyway" scheduling-38 deploy/spread '{.spec.template.spec.topologySpreadConstraints[0].whenUnsatisfiable}' ScheduleAnyway
up "spread is ready" scheduling-38 deploy/spread
