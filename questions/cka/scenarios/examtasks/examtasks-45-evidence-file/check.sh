source /questions/_shared/exam.sh
run "The error line is saved" 'grep -q "row 5531: unexpected delimiter" /course/examtasks/45/importer.log'
