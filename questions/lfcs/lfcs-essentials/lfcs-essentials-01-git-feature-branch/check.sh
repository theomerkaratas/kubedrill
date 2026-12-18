source /questions/_shared/linux.sh
chk "The branch feature/login is in origin" <<'EOF'
git --git-dir=/srv/lfcs-git/origin.git rev-parse --verify refs/heads/feature/login
EOF
chk "It has login.txt with the text login page" <<'EOF'
[ "$(git --git-dir=/srv/lfcs-git/origin.git show feature/login:login.txt | tr -d '\n')" = "login page" ]
EOF
chk "The commit message is Add login page" <<'EOF'
[ "$(git --git-dir=/srv/lfcs-git/origin.git log -1 --format=%s feature/login)" = "Add login page" ]
EOF
chk "main has not changed" <<'EOF'
[ "$(git --git-dir=/srv/lfcs-git/origin.git rev-list --count main)" = 1 ]
EOF
