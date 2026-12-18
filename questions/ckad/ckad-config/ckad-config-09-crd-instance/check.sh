source /questions/_shared/exam.sh
file_is /course/ckad/crd-instance/crd.txt 'crontabs.stable.example.com' && pass "crd.txt has the CRD name" || fail "crd.txt has the CRD name"
eq "cronSpec is set" ckad-crd-instance crontab.stable.example.com/nightly '{.spec.cronSpec}' '0 3 * * *'
eq "image is set" ckad-crd-instance crontab.stable.example.com/nightly '{.spec.image}' backup:1.4
eq "replicas is 2" ckad-crd-instance crontab.stable.example.com/nightly '{.spec.replicas}' 2
