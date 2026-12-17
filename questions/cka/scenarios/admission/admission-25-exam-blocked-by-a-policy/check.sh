source /questions/_shared/exam.sh
like "reports exists with an owner label" jx-owner deployment/reports '{.metadata.labels.owner}' '.+'
