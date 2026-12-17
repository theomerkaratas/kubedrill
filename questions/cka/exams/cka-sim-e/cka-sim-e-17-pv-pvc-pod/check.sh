source /questions/_shared/exam.sh
eq "The volume is 512Mi" default pv/e-reports-pv '{.spec.capacity.storage}' 512Mi
eq "It uses hostPath /srv/e-reports" default pv/e-reports-pv '{.spec.hostPath.path}' /srv/e-reports
eq "The claim is bound to it" e-reports pvc/reports '{.spec.volumeName}' e-reports-pv
soon "The Pod has written ready into /out/status" '[ "$(kubectl -n e-reports exec writer -- cat /out/status)" = ready ]'
