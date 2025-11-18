---
title: "m6APrediction"
author: "Yuechen.Lyu"
date: "2025-11-18"
output: html_document
---

```{r setup, include=FALSE}
knitr::opts_chunk$set(echo = TRUE)
```

## R Markdown

This is an R Markdown document. Markdown is a simple formatting syntax for authoring HTML, PDF, and MS Word documents. For more details on using R Markdown see <http://rmarkdown.rstudio.com>.

When you click the **Knit** button a document will be generated that includes both content as well as the output of any embedded R code chunks within the document. You can embed an R code chunk like this:

```{r cars}
summary(cars)
```

# m6APrediction

m6APrediction is an R package for predicting m6A methylation sites using a Random Forest model.

## Installation

You can install the package directly from GitHub using:

```r
# install.packages("remotes")  # Uncomment if you don't have remotes installed
remotes::install_github("YourGitHubUserName/m6APrediction")


---

### 4️⃣ 添加最小示例代码

```markdown
## Example

library(m6APrediction)

# Load example model from the package
model <- readRDS(system.file("extdata", "rf_fit.rds", package = "m6APrediction"))

# Example single prediction
example_single <- data.frame(
  gc_content = 0.5,
  RNA_type = factor("mRNA", levels = c("mRNA","lncRNA")),
  RNA_region = factor("exon", levels = c("exon","intron")),
  exon_length = 200,
  distance_to_junction = 50,
  evolutionary_conservation = 0.8,
  nt_pos1 = "A",
  nt_pos2 = "T",
  nt_pos3 = "G",
  nt_pos4 = "C",
  nt_pos5 = "A"
)
prediction_single(example_single, model)

# Example multiple predictions
example_multiple <- data.frame(
  gc_content = c(0.5, 0.6),
  RNA_type = factor(c("mRNA","lncRNA"), levels=c("mRNA","lncRNA")),
  RNA_region = factor(c("exon","intron"), levels=c("exon","intron")),
  exon_length = c(200,150),
  distance_to_junction = c(50,20),
  evolutionary_conservation = c(0.8,0.6),
  nt_pos1 = c("A","G"),
  nt_pos2 = c("T","C"),
  nt_pos3 = c("G","A"),
  nt_pos4 = c("C","T"),
  nt_pos5 = c("A","G")
)
prediction_multiple(example_multiple, model)

