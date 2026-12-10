library(tidyverse)
df <- read_csv("../Datasets/transcriptomics_results.csv")
df
df[ grep("ribo", df$Description), ]

df_sign <- filter(df, abs(logFC.F.D1) > 1.5 & qval.F.D1 < .05)
df_sign

grep("ribosom", df_sign$Description)
df |> filter(grepl("ribosom", Description)) |>
  filter(qval.F.D1 < 0.05) |>
  arrange(-abs(logFC.F.D1))

library(readxl)
meta <- read_excel("../Datasets/")
