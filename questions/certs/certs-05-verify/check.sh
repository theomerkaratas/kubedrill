source /questions/_shared/learn.sh
check "fake.txt names the untrusted certificate" file_is /course/ct05/fake.txt 'b.crt'
