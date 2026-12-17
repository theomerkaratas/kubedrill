source /questions/_shared/exam.sh
run "ash and cedar" '[ "$(sort /course/services/42/backends.txt | xargs)" = "ash cedar" ]'
