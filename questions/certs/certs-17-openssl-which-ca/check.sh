source /questions/_shared/learn.sh
check "answer.txt names the signing CA" file_is /course/ct17/answer.txt ca-new.crt
