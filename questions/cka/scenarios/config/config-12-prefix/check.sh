source /questions/_shared/learn.sh
ev() { [ "$(kubectl -n cf12 exec app -- printenv DB_HOST)" = db.internal ]; }
check "The container sees DB_HOST=db.internal" ev
