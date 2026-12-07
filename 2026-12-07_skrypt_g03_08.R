# Paczki i dane
library(tidyverse)

# Dane
nieloty <- penguins

# Obliczenia w grupach, tymczasowych
# Argument .by = xxx

# Średnia masa gatunku i różnica masy ptaka od tej średniej
dplyr::mutate(
  nieloty,
  srednia_gatunku = mean(body_mass, na.rm = TRUE),
  roznica = body_mass - srednia_gatunku,
  .by = species,
  .keep = "used"
)

# Wartości warunkowe
# dplyr::if_else(WARUNEK, JESLI_TRUE, JESLI_FALSE)
# Podział ptaków na duże i małe (granica to 4500 g)
# jeśli duży to "duży" jeśli mały to "mały"
dplyr::mutate(
  nieloty,
  rozmiar = dplyr::if_else(body_mass > 4500, "duży", "mały"),
  .keep = "used"
)

# Wartości warunkowe
# Przełącznik o dowolnej liczbie argumentów
# dplyr::case_when()

# Trzy klasy masy ciała
# < 3500 lekki
# < 4500 średni
# >= 4500 cięzki
# case_when(warunek_1 ~ "wynik",
# warunek_2 ~ "wynik2")

dplyr::mutate(
  nieloty,
  klasa = dplyr::case_when(
    body_mass < 3500 ~ "lekki",
    body_mass < 4500 ~ "średni",
    body_mass >= 4500 ~ "ciężki"
  ),
  .keep = "used"
)

# case_when z argumentem .default - czyli wszystkie pozostałe wartości
# .default wypełni również wiersze z NA
dplyr::mutate(
  nieloty,
  klasa = dplyr::case_when(
    body_mass < 3500 ~ "lekki",
    body_mass < 4500 ~ "średni",
    .default = "ciężkie"
  ),
  .keep = "used"
)

# Jak wyżej z dosłownym sprawdzeniem wartości NA
# NA ma dać "brak danych"

dplyr::mutate(
  nieloty,
  klasa = dplyr::case_when(
    is.na(body_mass) ~ "brak danych",
    body_mass < 3500 ~ "lekki",
    body_mass < 4500 ~ "średni",
    .default = "ciężki"
  ),
  .keep = "used"
)

dplyr::mutate(
  nieloty,
  klasa = dplyr::case_when(
    body_mass < 3500 ~ "lekki",
    body_mass < 4500 ~ "średni",
    body_mass > 4500 ~ "ciężki",
    .unmatched = "error",
  ),
  .keep = "used"
)

# Zdefiniuj nową kolumnę gdzie sprawdzisz czy pingwin to Gentoo i jest samcem/samicą (lub brak danych)
# I wszystkie inne gatunki w jednym worku
dplyr::mutate(
  nieloty,
  pingwin = dplyr::case_when(
    species == "Gentoo" & sex == "male" ~ "samiec Gentoo",
    species == "Gentoo" ~ "Gentoo (samica lub brak danych)",
    .default = "inny gatunek"
  ),
  .keep = "used"
)

# Wymiana/poprawa wartości na podstawie porównania z argumentem
# dplyr::replace_when()

# Masa pingwina powyżej 6000 jest zła, powinno być tam NA
# replace_when(KOLUMNA, warunek_logiczny ~ WARTOŚĆ)
dplyr::mutate(
  nieloty,
  body_mass = dplyr::replace_when(body_mass, body_mass > 6000 ~ NA)
)
