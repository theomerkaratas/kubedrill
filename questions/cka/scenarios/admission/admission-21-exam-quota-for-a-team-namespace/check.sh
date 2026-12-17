source /questions/_shared/exam.sh
eq "Pods" jx-team resourcequota/team '{.spec.hard.pods}' 8
eq "CPU" jx-team resourcequota/team '{.spec.hard.requests\.cpu}' 2
eq "Memory" jx-team resourcequota/team '{.spec.hard.requests\.memory}' 4Gi
