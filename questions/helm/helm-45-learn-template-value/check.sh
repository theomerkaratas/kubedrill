source /questions/_shared/learn.sh
check "Release card is installed" deployed h45 card
check "Without a value, owner is nobody" is h45 configmap/card-hello '{.data.owner}' nobody
renders_alice() { helm template card /course/h45/chart --set owner=alice | grep -Eq 'owner: "?alice"?'; }
check "With --set owner=alice, owner is alice" renders_alice
