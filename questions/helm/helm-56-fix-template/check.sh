source /questions/_shared/learn.sh
dp() { deployed hz56 app; }
check "Release app is deployed" dp
check "The message is rendered" is hz56 configmap/app-hello '{.data.message}' 'hello'
