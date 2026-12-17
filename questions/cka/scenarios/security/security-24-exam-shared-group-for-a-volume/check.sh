source /questions/_shared/exam.sh
soon "/incoming belongs to group 4500" '[ "$(kubectl -n hx-fs exec uploader -- stat -c %g /incoming)" = 4500 ]'
eq "User 1500" hx-fs pod/uploader '{.spec.securityContext.runAsUser}' 1500
