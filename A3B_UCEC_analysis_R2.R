#!/usr/bin/env Rscript
# R2 reproducible analysis: APOBEC3B expression in TCGA-UCEC.
# Primary survival endpoints: cBioPortal OS and PFS. Historical Xena PFI is a cross-check only.
# The Xena high/low labels are imported labels; their original cut-point derivation is undocumented.

suppressPackageStartupMessages({
  for (p in c("readxl","readr","dplyr","tidyr","stringr","survival","broom","rstatix","ggplot2","purrr")) {
    if (!requireNamespace(p, quietly=TRUE)) stop("Install package: ", p)
    library(p, character.only=TRUE)
  }
})
args <- commandArgs(TRUE)
clinical_file <- if (length(args)>=1) args[1] else "cbio_clinical_data_1.xlsx"
xena_file <- if (length(args)>=2) args[2] else "TCGA.UCEC.sampleMap_HiSeqV2.gz"
out <- if (length(args)>=3) args[3] else "R2_analysis_outputs"
dir.create(out, recursive=TRUE, showWarnings=FALSE)
stopifnot(file.exists(clinical_file), file.exists(xena_file))

clinical <- readxl::read_excel(clinical_file, sheet="clinical data") |> as.data.frame()
historical <- readxl::read_excel(clinical_file, sheet="protein exp") |> as.data.frame()
# Complete Xena matrix: genes in rows, sample barcodes in columns.
xena <- readr::read_tsv(xena_file, show_col_types=FALSE, progress=FALSE, name_repair="minimal")
a3b <- xena |> dplyr::filter(.data$sample=="APOBEC3B")
if (nrow(a3b)!=1) stop("Expected one APOBEC3B gene row; found ",nrow(a3b))
expr <- a3b |> tidyr::pivot_longer(-sample,names_to="sampleId",values_to="A3B_expr") |>
  dplyr::mutate(A3B_expr=as.numeric(A3B_expr),patientId=substr(sampleId,1,12),
                sample_type=substr(sampleId,14,15)) |>
  dplyr::filter(sample_type=="01")
if (anyDuplicated(expr$patientId)) stop("Duplicate primary-tumour patient IDs in Xena matrix.")
clinical <- clinical |> dplyr::mutate(patientId=as.character(patientId))
matched <- expr |> dplyr::inner_join(clinical,by="patientId",suffix=c("_xena","_cbio"))

# Preserve imported UCSC high/low labels; the 7.861/7.882 boundary is descriptive,
# not a documented outcome-independent derivation. TCGA-AJ-A3BH-01 was absent from
# the historical worksheet and is assigned high only because its archived value is 9.234.
label_col <- "gene expression RNAseq - IlluminaHiSeq: APOBEC3B"
labels <- historical |> dplyr::transmute(sampleId=as.character(sample),
  A3B_group=tolower(as.character(.data[[label_col]])),
  PFI=as.integer(PFI), PFI_days=as.numeric(PFI.time))
matched <- matched |> dplyr::left_join(labels,by="sampleId") |>
  dplyr::mutate(
    A3B_group=dplyr::case_when(!is.na(A3B_group) ~ A3B_group,
      sampleId=="TCGA-AJ-A3BH-01" & abs(A3B_expr-9.234)<0.0006 ~ "high",
      A3B_expr>=7.882 ~ "high", A3B_expr<=7.861 ~ "low", TRUE ~ NA_character_),
    TMB=as.numeric(TMB_NONSYNONYMOUS),
    OS_time=as.numeric(OS_MONTHS), PFS_time=as.numeric(PFS_MONTHS),
    OS_event=dplyr::case_when(grepl("^1",as.character(OS_STATUS))~1L,
                              grepl("^0",as.character(OS_STATUS))~0L,TRUE~NA_integer_),
    PFS_event=dplyr::case_when(grepl("^1",as.character(PFS_STATUS))~1L,
                               grepl("^0",as.character(PFS_STATUS))~0L,TRUE~NA_integer_))
expr_cohort <- matched |> dplyr::filter(!is.na(SUBTYPE),SUBTYPE!="",is.finite(A3B_expr))
surv <- expr_cohort |> dplyr::filter(is.finite(OS_time),is.finite(PFS_time),
  !is.na(OS_event),!is.na(PFS_event),A3B_group %in% c("low","high")) |>
  dplyr::mutate(A3B_z=as.numeric(scale(A3B_expr)),
    SUBTYPE=factor(SUBTYPE,levels=c("UCEC_POLE","UCEC_MSI","UCEC_CN_LOW","UCEC_CN_HIGH"),
      labels=c("POLE","MSI","CN-low","CN-high")),
    A3B_group=factor(A3B_group,levels=c("low","high")))
expr_cohort <- expr_cohort |> dplyr::mutate(
  SUBTYPE=factor(SUBTYPE,levels=c("UCEC_POLE","UCEC_MSI","UCEC_CN_LOW","UCEC_CN_HIGH"),
    labels=c("POLE","MSI","CN-low","CN-high")))
if (nrow(expr_cohort)!=140) warning("Expected n=140 expression cohort; found ",nrow(expr_cohort))
if (nrow(surv)!=139) warning("Expected n=139 survival cohort; found ",nrow(surv))

# Cohort flow and subtype distribution.
flow <- tibble::tibble(stage=c("cBioPortal clinical patients","Complete Xena samples",
 "Xena primary tumours","Matched primary tumours","Unmatched primary samples",
 "Matched cases without subtype","Expression/subtype/TMB cohort","OS/PFS cohort"),
 n=c(nrow(clinical),ncol(xena)-1,sum(substr(names(xena)[-1],14,15)=="01"),
      nrow(matched),sum(substr(names(xena)[-1],14,15)=="01")-nrow(matched),
      sum(is.na(matched$SUBTYPE)|matched$SUBTYPE==""),nrow(expr_cohort),nrow(surv)))
readr::write_csv(flow,file.path(out,"R2_cohort_flow.csv"))
readr::write_csv(clinical |> dplyr::count(SUBTYPE,name="n") |> dplyr::mutate(percent=100*n/nrow(clinical)),
                 file.path(out,"R2_subtype_counts_500.csv"))
readr::write_csv(expr_cohort,file.path(out,"R2_expression_cohort.csv"))
readr::write_csv(surv,file.path(out,"R2_survival_cohort.csv"))

# Subtype expression differences and Holm-adjusted Dunn tests.
subtype_summary <- expr_cohort |> dplyr::group_by(SUBTYPE) |>
  dplyr::summarise(n=dplyr::n(),median=median(A3B_expr),q1=quantile(A3B_expr,.25),
    q3=quantile(A3B_expr,.75),mean=mean(A3B_expr),sd=sd(A3B_expr),.groups="drop")
kw <- rstatix::kruskal_test(expr_cohort,A3B_expr~SUBTYPE)
dunn <- rstatix::dunn_test(expr_cohort,A3B_expr~SUBTYPE,p.adjust.method="holm")
readr::write_csv(subtype_summary,file.path(out,"R2_subtype_expression_summary.csv"))
readr::write_csv(kw,file.path(out,"R2_kruskal_wallis.csv"))
readr::write_csv(dunn,file.path(out,"R2_dunn_holm.csv"))

# TMB_NONSYNONYMOUS is treated as a source field; do not infer an undocumented denominator/unit.
tmb_cor <- expr_cohort |> dplyr::group_by(SUBTYPE) |> dplyr::group_modify(~{
  z <- .x |> dplyr::filter(is.finite(A3B_expr),is.finite(TMB))
  if(nrow(z)<3) return(tibble::tibble(n=nrow(z),rho=NA_real_,p=NA_real_))
  ct <- suppressWarnings(cor.test(z$A3B_expr,z$TMB,method="spearman",exact=FALSE))
  tibble::tibble(n=nrow(z),rho=unname(ct$estimate),p=ct$p.value)
}) |> dplyr::ungroup()
readr::write_csv(tmb_cor,file.path(out,"R2_TMB_correlations.csv"))

# Primary survival models: OS and cBioPortal PFS.
cox <- function(f,d) survival::coxph(f,data=d,ties="efron",x=TRUE)
m_os_strat <- cox(Surv(OS_time,OS_event)~A3B_z+strata(SUBTYPE),surv)
m_pfs_strat <- cox(Surv(PFS_time,PFS_event)~A3B_z+strata(SUBTYPE),surv)
m_os_pool <- cox(Surv(OS_time,OS_event)~A3B_z,surv)
m_pfs_pool <- cox(Surv(PFS_time,PFS_event)~A3B_z,surv)
m_os_hilo <- cox(Surv(OS_time,OS_event)~A3B_group,surv)
m_pfs_hilo <- cox(Surv(PFS_time,PFS_event)~A3B_group,surv)
model_row <- function(m,endpoint,kind) broom::tidy(m,exponentiate=TRUE,conf.int=TRUE) |>
  dplyr::mutate(endpoint=endpoint,model=kind,n=m$n,events=m$nevent) |>
  dplyr::select(endpoint,model,term,estimate,conf.low,conf.high,p.value,n,events)
models <- dplyr::bind_rows(
 model_row(m_os_strat,"OS","continuous_per_SD_stratified"),
 model_row(m_pfs_strat,"PFS","continuous_per_SD_stratified"),
 model_row(m_os_pool,"OS","continuous_per_SD_pooled"),
 model_row(m_pfs_pool,"PFS","continuous_per_SD_pooled"),
 model_row(m_os_hilo,"OS","imported_high_vs_low_pooled"),
 model_row(m_pfs_hilo,"PFS","imported_high_vs_low_pooled"))
readr::write_csv(models,file.path(out,"R2_cox_models.csv"))

# Interactions: subtype interaction excludes POLE; MSI interaction uses all 139 cases.
np <- surv |> dplyr::filter(SUBTYPE!="POLE") |> droplevels()
interactions <- list(
 "A3B_by_subtype_OS_excluding_POLE"=anova(cox(Surv(OS_time,OS_event)~A3B_z+SUBTYPE,np),
   cox(Surv(OS_time,OS_event)~A3B_z*SUBTYPE,np),test="LRT")[2,"P(>|Chi|)"],
 "A3B_by_subtype_PFS_excluding_POLE"=anova(cox(Surv(PFS_time,PFS_event)~A3B_z+SUBTYPE,np),
   cox(Surv(PFS_time,PFS_event)~A3B_z*SUBTYPE,np),test="LRT")[2,"P(>|Chi|)"],
 "A3B_by_MSI_OS_full_cohort"=anova(cox(Surv(OS_time,OS_event)~A3B_z+I(SUBTYPE=="MSI"),surv),
   cox(Surv(OS_time,OS_event)~A3B_z*I(SUBTYPE=="MSI"),surv),test="LRT")[2,"P(>|Chi|)"],
 "A3B_by_MSI_PFS_full_cohort"=anova(cox(Surv(PFS_time,PFS_event)~A3B_z+I(SUBTYPE=="MSI"),surv),
   cox(Surv(PFS_time,PFS_event)~A3B_z*I(SUBTYPE=="MSI"),surv),test="LRT")[2,"P(>|Chi|)"])
readr::write_csv(tibble::tibble(test=names(interactions),p_value=unlist(interactions)),
                 file.path(out,"R2_interaction_tests.csv"))

# PH, nonlinear expression and influence diagnostics.
diagnostic_row <- function(m,endpoint,timevar,eventvar) {
 zph <- tryCatch(cox.zph(m,transform="log"),error=function(e) NULL)
 ph <- if(is.null(zph)) NA_real_ else as.numeric(zph$table[1,"p"])
 spline <- cox(as.formula(paste0("Surv(",timevar,",",eventvar,")~splines::ns(A3B_z,df=3)+strata(SUBTYPE)")),surv)
 linear <- if(endpoint=="OS") m_os_strat else m_pfs_strat
 lp <- tryCatch(anova(linear,spline,test="LRT")[2,"P(>|Chi|)"],error=function(e) NA_real_)
 dfb <- tryCatch(residuals(m,type="dfbeta"),error=function(e) NA_real_)
 tibble::tibble(endpoint=endpoint,PH_p=ph,spline_LRT_p=as.numeric(lp),
   max_abs_DFBETA=if(all(is.na(dfb))) NA_real_ else max(abs(dfb),na.rm=TRUE),
   screening_threshold=2/sqrt(m$nevent))
}
diagnostics <- dplyr::bind_rows(
 diagnostic_row(m_os_strat,"OS","OS_time","OS_event"),
 diagnostic_row(m_pfs_strat,"PFS","PFS_time","PFS_event"))
readr::write_csv(diagnostics,file.path(out,"R2_model_diagnostics.csv"))

# Covariate coding: unknown grade/histology/radiotherapy remain NA, not zero.
ccdat <- surv |> dplyr::mutate(
 grade3=dplyr::case_when(GRADE%in%c("G3","High Grade")~1,
                         GRADE%in%c("G1","G2")~0,TRUE~NA_real_),
 serous=dplyr::case_when(grepl("Serous",CANCER_TYPE_DETAILED,ignore.case=TRUE)~1,
   grepl("Endometrioid|Mixed",CANCER_TYPE_DETAILED,ignore.case=TRUE)~0,TRUE~NA_real_),
 rt=dplyr::case_when(RADIATION_THERAPY=="Yes"~1,RADIATION_THERAPY=="No"~0,TRUE~NA_real_))
cc <- ccdat |> dplyr::filter(complete.cases(A3B_group,AGE,grade3,serous,rt))
cc_models <- purrr::map_dfr(c("OS","PFS"),function(ep) {
 tv<-paste0(ep,"_time"); ev<-paste0(ep,"_event")
 u<-cox(as.formula(paste0("Surv(",tv,",",ev,")~A3B_group")),cc)
 a<-cox(as.formula(paste0("Surv(",tv,",",ev,")~A3B_group+AGE+grade3+serous+rt")),cc)
 dplyr::bind_rows(model_row(u,ep,"unadjusted_same_complete_case"),
                  model_row(a,ep,"adjusted_five_parameter_complete_case"))
})
readr::write_csv(cc_models,file.path(out,"R2_complete_case_models.csv"))

# Median split is a sensitivity analysis only, not independent validation.
med <- median(surv$A3B_expr,na.rm=TRUE)
surv$median_group <- ifelse(surv$A3B_expr>med,"high","low")
median_models <- purrr::map_dfr(c("OS","PFS"),function(ep) {
 tv<-paste0(ep,"_time"); ev<-paste0(ep,"_event")
 model_row(cox(as.formula(paste0("Surv(",tv,",",ev,")~median_group")),surv),ep,"median_split_sensitivity")
})
readr::write_csv(median_models,file.path(out,"R2_median_split_sensitivity.csv"))

# Historical Xena PFI versus cBioPortal PFS is a concordance check, not endpoint equivalence.
pfi_check <- historical |> dplyr::transmute(sampleId=as.character(sample),PFI=as.integer(PFI),
  PFI_days=as.numeric(PFI.time)) |> dplyr::inner_join(
    surv |> dplyr::select(sampleId,PFS_event,PFS_time),by="sampleId") |>
  dplyr::mutate(PFI_months=PFI_days/30.4375,event_match=PFI==PFS_event,
                abs_time_diff_months=abs(PFI_months-PFS_time))
readr::write_csv(pfi_check,file.path(out,"R2_PFI_PFS_crosscheck.csv"))

# Figures. TMB_NONSYNONYMOUS axis has no claimed measurement unit.
p1 <- ggplot(expr_cohort,aes(SUBTYPE,A3B_expr,fill=SUBTYPE))+
 geom_boxplot(outlier.shape=NA,alpha=.7)+geom_jitter(width=.12,size=1.2,alpha=.6)+
 labs(x="TCGA molecular subtype",y="APOBEC3B expression, log2(normalized RSEM + 1)")+theme_bw()+
 theme(legend.position="none")
ggsave(file.path(out,"R2_A3B_expression_by_subtype.png"),p1,width=7,height=5,dpi=400)
p2 <- ggplot(expr_cohort,aes(A3B_expr,TMB,colour=SUBTYPE))+geom_point(alpha=.8)+facet_wrap(~SUBTYPE)+
 labs(x="APOBEC3B expression, log2(normalized RSEM + 1)",
      y="TMB_NONSYNONYMOUS source field (unit/denominator not documented)")+theme_bw()
ggsave(file.path(out,"R2_A3B_vs_TMB.png"),p2,width=9,height=6,dpi=400)
for(ep in c("OS","PFS")) {
 tv<-paste0(ep,"_time"); ev<-paste0(ep,"_event")
 sf<-survfit(as.formula(paste0("Surv(",tv,",",ev,")~A3B_group")),surv)
 gp<-survminer::ggsurvplot(sf,data=surv,conf.int=TRUE,risk.table=TRUE,censor=TRUE,
   censor.shape="+",break.time.by=12,xlim=c(0,72),palette=c("#2878B5","#E69F00"),
   xlab="Time from diagnosis (months)",ylab=ifelse(ep=="OS","Overall survival","Progression-free survival"),
   legend.title="Imported A3B group",legend.labs=c("Low","High"),pval=TRUE)
 ggplot2::ggsave(file.path(out,paste0("R2_KM_",ep,".png")),
   survminer::arrange_ggsurvplots(list(gp),print=FALSE),width=8,height=7,dpi=400)
}
writeLines(capture.output(sessionInfo()),file.path(out,"R2_sessionInfo.txt"))
writeLines(capture.output(list(n_clinical=nrow(clinical),n_xena=ncol(xena)-1,
 n_primary=nrow(expr),n_matched=nrow(matched),n_expression=nrow(expr_cohort),
 n_survival=nrow(surv),OS_events=sum(surv$OS_event),PFS_events=sum(surv$PFS_event),
 PFI_PFS_event_concordance=mean(pfi_check$event_match),
 median_abs_time_difference_months=median(pfi_check$abs_time_diff_months,na.rm=TRUE))),
 file.path(out,"R2_run_summary.txt"))
message("R2 analysis outputs saved to ",normalizePath(out))
