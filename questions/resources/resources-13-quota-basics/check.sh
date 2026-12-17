source /questions/_shared/exam.sh
like "CPU budget" resources-13 quota/budget '{.spec.hard.requests\.cpu}' '^(1500m|1\.5)$'
eq "Memory budget" resources-13 quota/budget '{.spec.hard.requests\.memory}' 2Gi
eq "Pod count" resources-13 quota/budget '{.spec.hard.pods}' 6
