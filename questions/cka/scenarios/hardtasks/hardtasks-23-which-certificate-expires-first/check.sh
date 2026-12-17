source /questions/_shared/constraint.sh
run "catalog.crt expires first" '[ "$(tr -d "[:space:]" < /course/hard/23/first)" = catalog.crt ]'
run "billing.crt and catalog.crt need renewal" '[ "$(tr -d "[:blank:]" < /course/hard/23/renew | grep . | sort | tr "\n" " ")" = "billing.crt catalog.crt " ]'
