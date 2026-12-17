source /questions/_shared/learn.sh
p() { on "$CONTROLPLANE" 'grep -q "Welcome to nginx" /course/pd06/page.html'; }
check "page.html is the nginx welcome page" p
