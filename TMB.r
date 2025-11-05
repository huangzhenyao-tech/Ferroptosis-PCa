load('TCGA_SKCM.RData')
tcga.data=log(dt+1)
load('Clinical.RData')
comsamples=intersect(c(paste0(rownames(clinical),'-01'),paste0(rownames(clinical),'-03'),paste0(rownames(clinical),'-06')),colnames(tcga.data))
gs=c('XX','XX')
data=tcga.data[gs,comsamples]

TMB.score=data.table::fread("mutation-load.txt",data.table = F)
rownames(TMB.score)=TMB.score[,3]

com1=intersect(comsamples,rownames(TMB.score))
TMB.score1=log2(as.numeric(TMB.score[com1,5])+1)
colType1 = 'nejm'
mypal = pal_nejm(alpha = 0.7)(7)

p1=cor_point(x=data1[inds1],y=TMB.score1[inds1],top_col=mypal[1],right_col=mypal[2],method = 'spearman'
             ,ylab=paste0('TMB score')
             ,xlab=paste0('Log2 (',dnaName,' expression)')
             ,marginal.type='density')
