# Paczki i dane
library(tidyverse)

# Star wars dane
swars <- dplyr::starwars

# Wybór wszystkich kolumn, które są numeryczne

# Własna funkcja
cukinia <- function(x) {
  x + 2
}

# Wektor wartości liczbowych
marchewka <- c(1, 7, 67, 80, 5, 13)

# Wykorzystanie funkcji na wektorze
cukinia(marchewka)

# Wybór zmiennych (kolumn) zgodnie z funkcją
# dplyr::where()
# Wszystkie kolumny numeryczne
dplyr::select(swars, dplyr::where(\(kolumna) is.numeric(kolumna)))

# Wszystkie kolumny tekstowe
dplyr::select(swars, dplyr::where(\(x) is.character(x)))

# Wszystkie kolumny tekstowe, które zawierają "r" w nazwie
dplyr::select(swars, dplyr::where(\(x) is.character(x)) & dplyr::contains("r"))

# Wybór kolumn numerycznych, w których średnia jest niższa niż 100
dplyr::select(
  swars,
  dplyr::where(\(x) is.numeric(x) && mean(x, na.rm = TRUE))
)

# Skalarne i wektorowe porównywanie
# & oraz | -> wektorowe
# && oraz || -> skalarne

# Wybór kolumn tekstowych i numerycznych które zaczynają się na "h"
dplyr::select(
  swars,
  dplyr::where(\(x) is.character(x) || is.numeric(x)) & dplyr::starts_with("h")
)

# Wybór kolumn numerycznych, w których średnia jest wyższa niż 70 i niższa niż 90
dplyr::select(swars, dplyr::where(\(x) is.numeric(x) && mean(x, na.rm = TRUE) > 70 && mean(x, na.rm = TRUE) < 90))

