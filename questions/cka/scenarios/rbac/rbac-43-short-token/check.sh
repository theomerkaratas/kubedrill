source /questions/_shared/exam.sh
run "It is a token for probe, valid 10 minutes" 'p=$(cut -d. -f2 /course/rbac/43/token | tr "_-" "/+"); j=$(printf "%s==" "$p" | base64 -d 2>/dev/null || true); grep -q "serviceaccount:rbac-43:probe" <<<"$j" && e=$(grep -oE "\"exp\":[0-9]+" <<<"$j" | cut -d: -f2) && i=$(grep -oE "\"iat\":[0-9]+" <<<"$j" | cut -d: -f2) && [ $((e-i)) -eq 600 ]'
