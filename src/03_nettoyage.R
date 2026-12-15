loto <- loto_raw

names(loto)
str(loto)
summary(loto)
colSums(is.na(loto))

head(loto$annee_numero_de_tirage)

library(dplyr)

loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)




head(loto$jour_de_tirage)
unique(loto$jour_de_tirage)


loto <- loto %>%
  mutate(jour_de_tirage = stringr::str_trim(jour_de_tirage))




loto <- loto %>%
  select(
    -contains("second_tirage"),
    -contains("code_gagnant"),
    -date_de_forclusion,
    -numero_7,
    -devise
  )


# Exporter le dataframe nettoyé en CSV
write.csv2(loto, "loto.csv", row.names = FALSE)

# Envoyer le fichier vers S3
system("aws s3 cp loto.csv s3://ilo/diffusion/projet/output/loto.csv")
