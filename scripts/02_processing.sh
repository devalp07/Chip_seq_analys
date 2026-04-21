# Convert SAM to BAM
samtools view -bS output.sam > output.bam

# Sort BAM
samtools sort output.bam -o sorted.bam
