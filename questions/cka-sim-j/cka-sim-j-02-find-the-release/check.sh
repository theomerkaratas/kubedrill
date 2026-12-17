source /questions/_shared/exam.sh
run "The release with busybox:1.31 is gone" 'out=$(helm list -n j-team-green -q) && ! grep -qx beacon <<<"$out"'
check "lantern is still installed" deployed j-team-red lantern
check "torch is still installed" deployed j-team-blue torch
