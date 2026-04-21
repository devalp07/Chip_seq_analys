library(ChIPseeker)
library(TxDb.Hsapiens.UCSC.hg38.knownGene)
library(clusterProfiler)
library(org.Hs.eg.db)
library(GenomicRanges)

peakfile <- read.table("peaks.bed", sep="\t", header=F)

gr <- makeGRangesFromDataFrame(
  peakfile,
  seqnames.field="V1",
  start.field="V2",
  end.field="V3"
)

txdb <- TxDb.Hsapiens.UCSC.hg38.knownGene

peakAnno <- annotatePeak(
  gr,
  tssRegion=c(-3000,3000),
  TxDb=txdb,
  annodb="org.Hs.eg.db"
)

plotAnnoBar(peakAnno)
plotAnnoPie(peakAnno)
plotDistToTSS(peakAnno)

write.table(as.data.frame(peakAnno), "annotation.txt", sep="\t")
