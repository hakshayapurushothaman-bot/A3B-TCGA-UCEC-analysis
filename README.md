## Data sources and provenance

### Clinical data

Clinical characteristics, molecular subtype annotations, tumour mutational burden (TMB) and survival variables were obtained from the TCGA Uterine Corpus Endometrial Carcinoma PanCancer Atlas study in cBioPortal (study ID: `ucec_tcga_pan_can_atlas_2018`). The clinical workbook contained 500 patient records and was downloaded on 15 September 2026.

cBioPortal is a dynamically maintained resource; therefore, the study is identified by its study ID and download date rather than being described as a version-fixed resource.

Source: https://www.cbioportal.org

### APOBEC3B expression data

APOBEC3B mRNA expression was obtained from the UCSC Xena TCGA Hub. The archived dataset was independently retrieved for provenance assessment and comparison.

- Dataset ID: `TCGA.UCEC.sampleMap/HiSeqV2`
- Dataset name: `TCGA_UCEC_exp_HiSeqV2`
- Dataset version: `2017-10-13`
- Hub: `https://tcga.xenahubs.net`
- Platform: `IlluminaHiSeq_RNASeqV2`
- Data level: TCGA Level 3 gene-level RSEM-normalised counts
- Transformation: `log2(norm_count + 1)`
- RNA type: polyA+
- Data producer: University of North Carolina TCGA Genome Characterization Center
- Processing: UCSC Xena TCGAscript, dated 13 October 2017
- Dataset dimensions: 20,531 gene identifiers across 201 samples.

The Xena metadata describes a default visualisation procedure in which gene values may be centred by subtracting the gene mean. This browser visualisation transformation is distinguished from the original downloaded expression matrix.

The original workbook worksheet name, `protein exp`, has been retained for traceability; however, its contents represent APOBEC3B mRNA expression, not protein expression.

The original Xena export query and browser-filter settings used to prepare the historical workbook were not preserved. Consequently, the precise procedure by which the 189 expression records were selected cannot be established. Manual truncation or browser filtering cannot be confirmed or excluded.

Source: https://xenabrowser.net

### Sample reconciliation and analysis cohort

The complete UCSC Xena dataset contains 201 samples, comprising 176 primary tumours, 24 normal tissue samples and one recurrent tumour sample. The historical expression workbook contained 189 samples, including 175 primary tumours, 13 normal tissue samples and one recurrent tumour sample. Twelve samples present in the complete Xena dataset were absent from the historical workbook (11 normal samples and one primary tumour, TCGA-AJ-A3BH-01). The reason for these omissions could not be established from the retained export records.

All 175 historical primary-tumour samples were retained in the revised expression input. Their expression values and high/low classifications matched exactly. The additional primary tumour, TCGA-AJ-A3BH-01, had an APOBEC3B expression value of 9.234 and was classified as high expression.

Of the 176 primary tumours in the complete Xena dataset, 146 matched the cBioPortal clinical dataset, whereas 30 could not be matched using the retained identifiers. Six matched records lacked molecular subtype annotations. The final cohort comprised 140 patients eligible for expression, molecular-subtype and TMB analyses: POLE (n = 14), MSI (n = 36), CN-low (n = 24) and CN-high (n = 66).

Overall survival (OS) and progression-free survival (PFS) analyses included 139 patients because one patient lacked the required follow-up time. Zero-time observations were retained. The analysis used one sample per patient.

### Expression-value comparison

APOBEC3B expression values were compared across the historical workbook, archived Xena matrix and live Xena data source using matching TCGA sample identifiers. All 189 historical workbook sample identifiers were present in the archived Xena matrix. However, 175 of 189 values matched after rounding the archived matrix values to three decimal places, whereas 14 differed at this precision. Of these 14 values, nine had absolute differences greater than 0.00051, and the maximum absolute difference was 0.0047.

In contrast, all 189 historical workbook expression values matched the corresponding live Xena API values exactly. All 175 historical primary-tumour expression values were also preserved exactly in the revised analysis input, with no changes to their historical high/low classifications. The additional primary tumour identified in the complete dataset was TCGA-AJ-A3BH-01.

These comparisons distinguish the archived matrix discrepancies from the live-source comparison. The complete Xena dataset was therefore used for the revised analysis, while the historical workbook was retained for traceability.

### Reproducibility and file integrity

The public repository includes the original analysis workbook, analysis scripts, data dictionary, archived Xena expression matrix, archived Xena metadata and SHA-256 checksum manifest (`CHECKSUMS.sha256`). The data dictionary describes the variables retained in both workbook sheets.

The original analysis snapshot is identified by commit SHA:

`324d822792dacda6f5af3ebccee544b6c286c9c2`

The provenance documentation and checksum records were updated in commit:

`3a36f5601d104ab9d4339dfc1e7de7dcdd570cc1`

The archived Xena expression matrix and metadata were subsequently added in commit:

`22203a32a506f4f4ecfd306bc36fcefc999ad1dc`

SHA-256 checksums for the clinical workbook, data dictionary and archived Xena source files are recorded in `CHECKSUMS.sha256`. The recorded checksums include:

- Clinical workbook: `acc9c6d0bd3db3bb67bd5b44514e363f8da58929a1f1a27cf9b7938dea937461`
- Data dictionary: `9e84880edea74433d804e0a2a0037ccff0f137e6626491b25e8ca3cd6d45ec01`
- Archived Xena expression matrix: `DEEA9885F872EBA1A27017B52612F310444C0470A4E1815BDA1ED91901C64F92`
- Archived Xena metadata: `B0282E619CACEBE96741D7200A9D9DBBA4BE55A11410C0DFB7C557DB598FF6`

The original cBioPortal export query settings and original Xena export/filter settings were not retained and cannot be reconstructed from the archived workbook. The reason for the 12 samples absent from the historical workbook also remains undetermined. These limitations are explicitly acknowledged rather than inferred. The complete 201-sample Xena dataset is available as the source for the revised analysis, with the final analytical cohort determined by clinical matching, tumour type, molecular subtype availability and endpoint completeness.
