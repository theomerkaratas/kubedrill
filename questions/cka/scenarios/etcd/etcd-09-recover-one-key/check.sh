source /questions/_shared/etcd.sh
check "etcd-lab is running" running
check "Key /config/license has its original value" key_is /config/license KX7-44Q-PLM
check "Key /config/last-deploy, written after the backup, is still there" key_is /config/last-deploy today
