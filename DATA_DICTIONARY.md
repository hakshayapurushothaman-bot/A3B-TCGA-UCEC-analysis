# Data dictionary

Companion documentation for `cbio_clinical_data_1.xlsx` in the A3B-TCGA-UCEC-analysis repository.

The workbook contains two worksheets. The original worksheet name `protein exp` is retained from the supplied workbook; its APOBEC3B measurements are RNA-sequencing mRNA expression values, not protein measurements. The numerical expression value is stored in `data`; the adjacent long column name stores the supplied high/low category.

Definitions below describe the fields as present in the archived workbook. Where a field's detailed derivation is not documented in the workbook, the description is deliberately limited to the supplied annotation; consult the originating cBioPortal/Xena documentation for full semantics.

| Worksheet | Column | Description | Stored type | Non-missing | Rows |
|---|---|---|---|---:|---:|
| clinical data | `studyId` | cBioPortal study identifier. | object | 500 | 500 |
| clinical data | `patientId` | Patient identifier. | object | 500 | 500 |
| clinical data | `sampleId` | Sample identifier/barcode. | object | 500 | 500 |
| clinical data | `ANEUPLOIDY_SCORE` | Anueploidy score as supplied in the cBioPortal export. | float64 | 487 | 500 |
| clinical data | `CANCER_TYPE` | Cancer type annotation. | object | 500 | 500 |
| clinical data | `CANCER_TYPE_DETAILED` | Detailed cancer type annotation. | object | 500 | 500 |
| clinical data | `FRACTION_GENOME_ALTERED` | Fraction of genome altered, as supplied. | float64 | 490 | 500 |
| clinical data | `GRADE` | Tumour grade annotation. | object | 500 | 500 |
| clinical data | `MSI_SCORE_MANTIS` | MANTIS microsatellite-instability score. | float64 | 497 | 500 |
| clinical data | `MSI_SENSOR_SCORE` | MSIsensor score. | float64 | 499 | 500 |
| clinical data | `MUTATION_COUNT` | Mutation count as supplied. | float64 | 488 | 500 |
| clinical data | `ONCOTREE_CODE` | OncoTree cancer-type code. | object | 500 | 500 |
| clinical data | `SAMPLE_TYPE` | Sample type annotation. | object | 500 | 500 |
| clinical data | `SOMATIC_STATUS` | Somatic matching/status annotation. | object | 500 | 500 |
| clinical data | `TBL_SCORE` | TBL score as supplied; retain source definition. | float64 | 495 | 500 |
| clinical data | `TISSUE_PROSPECTIVE_COLLECTION_INDICATOR` | Indicator for prospective tissue collection. | object | 495 | 500 |
| clinical data | `TISSUE_RETROSPECTIVE_COLLECTION_INDICATOR` | Indicator for retrospective tissue collection. | object | 500 | 500 |
| clinical data | `TISSUE_SOURCE_SITE` | Tissue source site name. | object | 500 | 500 |
| clinical data | `TISSUE_SOURCE_SITE_CODE` | Tissue source site code. | object | 500 | 500 |
| clinical data | `TMB_NONSYNONYMOUS` | Nonsynonymous tumour mutational burden value as supplied. | float64 | 488 | 500 |
| clinical data | `TUMOR_TISSUE_SITE` | Tumour tissue site. | object | 500 | 500 |
| clinical data | `TUMOR_TYPE` | Tumour type annotation. | object | 500 | 500 |
| clinical data | `AGE` | Age value as supplied in the clinical export. | float64 | 497 | 500 |
| clinical data | `AJCC_STAGING_EDITION` | AJCC staging edition/year annotation. | float64 | 427 | 500 |
| clinical data | `CANCER_TYPE_ACRONYM` | Cancer-type acronym. | object | 500 | 500 |
| clinical data | `DAYS_TO_BIRTH` | Days-to-birth value as supplied. | float64 | 496 | 500 |
| clinical data | `DAYS_TO_INITIAL_PATHOLOGIC_DIAGNOSIS` | Days to initial pathologic diagnosis. | float64 | 494 | 500 |
| clinical data | `DSS_MONTHS` | Disease-specific survival follow-up time in months. | float64 | 499 | 500 |
| clinical data | `DSS_STATUS` | Disease-specific survival status. | object | 498 | 500 |
| clinical data | `ETHNICITY` | Ethnicity annotation. | object | 350 | 500 |
| clinical data | `FORM_COMPLETION_DATE` | Date of form completion. | object | 500 | 500 |
| clinical data | `GENETIC_ANCESTRY_LABEL` | Genetic ancestry label. | object | 492 | 500 |
| clinical data | `HISTORY_NEOADJUVANT_TRTYN` | History of neoadjuvant treatment indicator. | object | 500 | 500 |
| clinical data | `ICD_10` | ICD-10 code. | object | 500 | 500 |
| clinical data | `ICD_O_3_HISTOLOGY` | ICD-O-3 histology code. | object | 500 | 500 |
| clinical data | `ICD_O_3_SITE` | ICD-O-3 site code. | object | 500 | 500 |
| clinical data | `INFORMED_CONSENT_VERIFIED` | Informed-consent verification indicator. | object | 500 | 500 |
| clinical data | `IN_PANCANPATHWAYS_FREEZE` | Indicator for inclusion in PanCancer pathways freeze. | object | 500 | 500 |
| clinical data | `OS_MONTHS` | Overall-survival follow-up time in months. | float64 | 499 | 500 |
| clinical data | `OS_STATUS` | Overall-survival status. | object | 500 | 500 |
| clinical data | `OTHER_PATIENT_ID` | Other patient identifier supplied in the export. | object | 500 | 500 |
| clinical data | `PERSON_NEOPLASM_CANCER_STATUS` | Person/neoplasm cancer-status annotation. | object | 466 | 500 |
| clinical data | `PFS_MONTHS` | Progression-free survival follow-up time in months. | float64 | 499 | 500 |
| clinical data | `PFS_STATUS` | Progression-free survival status. | object | 500 | 500 |
| clinical data | `PRIOR_DX` | Prior diagnosis indicator/annotation. | object | 500 | 500 |
| clinical data | `RACE` | Race annotation. | object | 470 | 500 |
| clinical data | `RADIATION_THERAPY` | Radiation therapy indicator. | object | 479 | 500 |
| clinical data | `SAMPLE_COUNT` | Sample count as supplied. | int64 | 500 | 500 |
| clinical data | `SEX` | Sex annotation. | object | 500 | 500 |
| clinical data | `SUBTYPE` | TCGA molecular subtype annotation as supplied. | object | 478 | 500 |
| clinical data | `WEIGHT` | Weight value as supplied. | float64 | 483 | 500 |
| protein exp | `sample` | Expression dataset sample barcode. | object | 189 | 189 |
| protein exp | `patient` | Expression dataset patient identifier. | object | 189 | 189 |
| protein exp | `PFI` | Progression-free interval event/status field supplied with expression data. | int64 | 189 | 189 |
| protein exp | `PFI.time` | Progression-free interval follow-up time supplied with expression data. | int64 | 189 | 189 |
| protein exp | `gene expression RNAseq - IlluminaHiSeq: APOBEC3B` | Supplied categorical APOBEC3B high/low classification; this is not the numeric expression value. | object | 189 | 189 |
| protein exp | `data` | Numeric APOBEC3B mRNA expression value; Xena unit is log2(norm_count + 1). | float64 | 189 | 189 |
**Endpoint distinction:** The historical `protein exp` worksheet contains the fields `PFI` and `PFI.time`, retained as supplied in the original workbook. The revised survival analysis uses `PFS_MONTHS` and `PFS_STATUS` from the cBioPortal `clinical data` worksheet. These fields are documented separately, and no equivalence between the two endpoint definitions is assumed.
