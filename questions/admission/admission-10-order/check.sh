source /questions/_shared/learn.sh
check "Pod from-sam exists" kubectl -n ad10 get pod from-sam
can() { kubectl -n ad10 auth can-i create pods --as=sam; }
check "sam may create Pods" can
