# Paczki
library(tidyverse)

# Dane star wars
swars <- dplyr::starwars

# dplyr::select()

# Własna funkcja
nazwa <- function(x){
  x + 2
}

# Wektor wartości liczbowych
mlem <- c(2, 1, 8, 5, 18)

# Wykorzystaj funkcję nazwa na wartościach mlem
nazwa(mlem)

# Wybór wszystkich kolumn numerycznych z ramki danych star wars
# dplyr::where()
dplyr::select(swars, dplyr::where(\(x) is.numeric(x)))

# & oraz |
# wariant wektorowy: & oraz |
# wariant skalarny: && oraz ||

# Wybór wszystkich kolumn tekstowych z "r" w nazwie
dplyr::select(swars, dplyr::where(\(i) is.character(i)) & dplyr::contains("r"))

# Wybór kolumn numerycznych, w których średnia jest niższa niż 100
dplyr::select(swars, dplyr::where(\(kolumna) is.numeric(kolumna) && mean(kolumna, na.rm = TRUE) < 100))

# Wybór kolumn tekstowych i numerycznych, które zaczynają się na "h"
dplyr::select(swars, dplyr::where(\(symbol) is.character(symbol) || is.numeric(symbol)) & dplyr::starts_with("h"))

# Wybór kolumn numerycznych, w których średnia jest wyższa niż 70 i niższa niż 90
dplyr::select(swars, dplyr::where(\(moja_kolumienka) is.numeric(moja_kolumienka) && mean(moja_kolumienka, na.rm = TRUE) > 70 && mean(moja_kolumienka, na.rm = TRUE) < 90))


