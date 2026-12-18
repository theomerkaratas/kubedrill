source /questions/_shared/linux.sh
node_sh <<'EOF'
command -v git >/dev/null || { apt-get update -qq; DEBIAN_FRONTEND=noninteractive apt-get install -y -qq git >/dev/null; }
rm -rf /srv/lfcs-git
mkdir -p /srv/lfcs-git
git init -q --bare -b main /srv/lfcs-git/origin.git
git clone -q /srv/lfcs-git/origin.git /srv/lfcs-git/seed 2>/dev/null
cd /srv/lfcs-git/seed
git config user.name setup
git config user.email setup@lfcs.test
echo "# app" > README.md
git add README.md
git commit -q -m "Initial commit"
git push -q origin HEAD:main
cd /
rm -rf /srv/lfcs-git/seed
EOF
