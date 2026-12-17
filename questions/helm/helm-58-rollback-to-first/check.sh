source /questions/_shared/learn.sh
check "The message is the original one" is hz58 configmap/app-hello '{.data.message}' 'first'
dp() { deployed hz58 app; }
check "Release app is deployed" dp
