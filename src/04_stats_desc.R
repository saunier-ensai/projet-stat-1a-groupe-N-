loto %>%
  filter(nombre_de_gagnant_au_rang1 > 0) %>%
  summarise(
    gain_moyen = mean(rapport_du_rang1),
    gain_min = min(rapport_du_rang1),
    gain_max = max(rapport_du_rang1)
  )

loto %>%
  summarise(
    proportion = mean(nombre_de_gagnant_au_rang1 > 0)
  )


loto %>%
  mutate(
    nb_grille_estimee = nombre_de_gagnant_au_rang9 / 0.0925
  )


loto %>%
  group_by(jour_de_tirage) %>%
  summarise(moyenne_grilles = mean(nombre_de_gagnant_au_rang9 / 0.0925))


library(ggplot2)

loto |>
  mutate(
    moyenne_numeros = rowMeans(across(starts_with("boule_")))
  ) |>
  ggplot(aes(x = moyenne_numeros)) +
  geom_histogram(
    bins = 50,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution de la moyenne des cinq numéros tirés",
    x = "Moyenne des cinq numéros",
    y = "Nombre de tirages"
  ) +
  theme_minimal()
