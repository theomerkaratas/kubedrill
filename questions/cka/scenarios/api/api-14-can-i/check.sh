source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "SelfSubjectAccessReview" /course/api14/review.json'; }
check "review.json is a SelfSubjectAccessReview" t1
t2() { on "$CONTROLPLANE" 'grep -Eq -- "allowed.*true" /course/api14/review.json'; }
check "The answer is allowed" t2
