process FASTQC {

    container 'quay.io/biocontainers/fastqc:0.12.1--hdfd78af_0'

    input:
    path reads

    output:
    path "*.html"
    path "*.zip"

    script:
    """
    fastqc ${reads}
    """
}

workflow {

    reads_ch = Channel.fromPath("data/*.fastq")

    FASTQC(reads_ch)
}
