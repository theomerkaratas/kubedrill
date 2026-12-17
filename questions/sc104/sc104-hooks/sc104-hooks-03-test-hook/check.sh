source /questions/_shared/exam.sh
run "The release has a test hook" 'helm get hooks web -n sc104-hooks-3 | grep -Eq "helm.sh/hook.?: *.?test"'
eq "The test has been run and passed" sc104-hooks-3 pod/web-smoke '{.status.phase}' Succeeded
