source /questions/_shared/learn.sh
valid() {
  local t p
  t=$(on "$CONTROLPLANE" 'cat /course/rb10/token') || return 1
  p=$(echo "$t" | cut -d. -f2 | tr '_-' '/+'); while [ $(( ${#p} % 4 )) -ne 0 ]; do p="$p="; done
  echo "$p" | base64 -d | grep -q '"sub":"system:serviceaccount:rb10:bot"'
}
check "/course/rb10/token is a token for ServiceAccount bot" valid
