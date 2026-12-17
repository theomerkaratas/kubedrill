source /questions/_shared/exam.sh
C=crd/reports.ops.kubedrill.io
as='--as=system:serviceaccount:team-lyra:auditor'
eq "The CRD is namespaced" default $C '{.spec.scope}' Namespaced
like "spec.owner is required" default $C '{.spec.versions[0].schema.openAPIV3Schema.properties.spec.required}' owner
eq "Report weekly belongs to finance" team-lyra reports.ops.kubedrill.io/weekly '{.spec.owner}' finance
run "auditor can list reports" "kubectl auth can-i list reports.ops.kubedrill.io -n team-lyra $as"
run "auditor cannot delete reports" "kubectl -n team-lyra get sa auditor >/dev/null && ! kubectl auth can-i delete reports.ops.kubedrill.io -n team-lyra $as"
run "auditor cannot list reports elsewhere" "kubectl -n team-lyra get sa auditor >/dev/null && ! kubectl auth can-i list reports.ops.kubedrill.io -n default $as"
