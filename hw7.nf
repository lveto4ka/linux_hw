#!/usr/bin/env nextflow
params.samplesheet = "samplesheet.csv"
params.reference = "reference.fasta"
params.min_mapq = 20
params.output = "result"
process FASTQC {
    publishDir params.output, mode: 'copy'
    input:
    tuple val(sample), path(forward), path(reverse)
    output:
    path "*_fastqc.html"
    path "*_fastqc.zip"
    script:
    """
    fastqc ${forward} ${reverse} 
    """
}
process BWA_INDEX {
    publishDir params.output, mode: 'copy'
    input:
    path reference
    output:
    path "reference.fasta*"
    script:
    """
    bwa-mem2 index ${reference}
    """
}
process BWA_ALIGN {
    publishDir params.output, mode: 'copy'
    input:
    tuple val(sample), path(reference), path(forward), path(reverse), path(index_file)
    output:
    tuple val(sample), path("${sample}_bwa.bam")
    script:
    """
    bwa-mem2 mem  ${reference} ${forward} ${reverse} | samtools view -b -o ${sample}_bwa.bam -
    """
}
process FILTER {
    publishDir params.output, mode: 'copy'
    input:
    tuple val(sample), path(bam)
    output:
    tuple val(sample), path("${sample}_mapq.bam"), path("${sample}_mapq.bam.bai") 
    script:
    """
    samtools view -b -q ${params.min_mapq} -o ${sample}_mapq.bam ${bam}
    samtools index ${sample}_mapq.bam 
   """
}
process MULTIQC {
    publishDir params.output, mode: 'copy'
    input:
    path fastqc_zips
    output:
    path "multiqc_report.html"
    script:
    """
    multiqc .
    """
}
workflow {
    samples = Channel.fromPath(params.samplesheet).splitCsv(header: true)
    reads = samples.map { row -> tuple(row.sample, file(row.forward), file(row.reverse))
    }
    reads_for_bwa = reads.map { sample, forward, reverse -> tuple(sample, file(params.reference), forward, reverse)
    }
    reference_index = BWA_INDEX(file(params.reference))
    FASTQC(reads)
    BWA_ALIGN(reads_for_bwa.combine(reference_index))
    FILTER (BWA_ALIGN.out)
    MULTIQC (FASTQC.out[1].collect())
}
