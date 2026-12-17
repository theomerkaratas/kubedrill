source /questions/_shared/learn.sh
fresh_ns cf02
fresh_dir /course/cf02
echo 'server { listen 8080; }' | put /course/cf02/nginx-extra.conf
