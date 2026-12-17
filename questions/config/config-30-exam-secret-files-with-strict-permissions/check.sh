source /questions/_shared/exam.sh
eq "defaultMode is 0400" cx-ssh pod/syncer '{.spec.volumes[?(@.name!="")].secret.defaultMode}' 256
soon "The file is mounted" 'kubectl -n cx-ssh exec syncer -- cat /keys/id_lab | grep -q not-a-real-key'
