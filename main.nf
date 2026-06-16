process FASTQC {

    container 'rnaseq-tools:v1'

    input:
    path reads

    output:
    path "*.html"

    script:
    """
    fastqc $reads
    """
}

workflow {

    Channel.fromPath("data/*.fastq.gz") | FASTQC
}
