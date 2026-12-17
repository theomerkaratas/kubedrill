source /questions/_shared/learn.sh
check "Deployment web-blue exists" kubectl -n kx51 get deployment web-blue
