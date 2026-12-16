source /questions/_shared/learn.sh
can() { kubectl -n rb14 auth can-i create pods --subresource=exec --as=nina; }
check "nina can exec into Pods" can
