source /questions/_shared/exam.sh
soon "Both files are in /etc/app" '[ "$(kubectl -n vx-app exec combined -- cat /etc/app/settings.ini /etc/app/token)" = "mode=fastt0p" ]'
