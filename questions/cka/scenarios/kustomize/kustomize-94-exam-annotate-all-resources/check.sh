source /questions/_shared/exam.sh
eq "Deployment is annotated" kx-owner deployment/web '{.metadata.annotations.owner}' team-atlas
eq "Service is annotated" kx-owner service/web '{.metadata.annotations.owner}' team-atlas
