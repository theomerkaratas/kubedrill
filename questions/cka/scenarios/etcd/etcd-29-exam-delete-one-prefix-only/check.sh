source /questions/_shared/exam.sh
source /questions/_shared/etcd.sh
check "The loadtest keys are gone" [ -z "$(lab get /loadtest/ --prefix --keys-only)" ]
check "/loadtest-config is still there" key_is /loadtest-config keep
check "/prod/db is still there" key_is /prod/db primary
