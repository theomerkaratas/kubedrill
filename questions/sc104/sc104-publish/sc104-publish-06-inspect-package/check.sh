source /questions/_shared/exam.sh
file_is /course/sc104/publish/6/version.txt 2.3.1 && pass "version.txt is 2.3.1" || fail "version.txt is 2.3.1"
file_is /course/sc104/publish/6/replicas.txt 4 && pass "replicas.txt is 4" || fail "replicas.txt is 4"
run "The package is untouched" 'test -f /course/sc104/publish/6/out/hello-2.3.1.tgz && ! test -d /course/sc104/publish/6/hello-unpacked'
