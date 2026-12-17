source /questions/_shared/learn.sh
check "owner is platform" is hz63 configmap/app-hello '{.data.owner}' 'platform'
dp() { deployed hz63 app; }
check "Release app is deployed" dp
