source /questions/_shared/learn.sh
can() { kubectl auth can-i "$@" --as=system:serviceaccount:rb06:bot; }
cannot() { ! can "$@"; }
check "bot can read pod logs" can get pods --subresource=log -n rb06
check "bot can still list pods" can list pods -n rb06
check "bot can not exec" cannot create pods --subresource=exec -n rb06
