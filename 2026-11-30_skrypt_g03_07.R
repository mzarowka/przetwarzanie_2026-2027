# Paczki
library(tidyverse)

# Dane
pingu <- penguins

# Przenieś na początek danych wszystkie kolumny typu factor
dplyr::relocate(pingu, dplyr::where(\(x) is.factor(x)))

# ----

# Praca na kolumnach, modyfikacja zawartości itd.
# dplyr::mutate()

# Załaduj dane z pingwingów
nieloty <- penguins

# Podziel kolumnę "klasycznie"
# bill_len przez bill_dep
# indeksowanie kolumn z $
nieloty$bill_len / nieloty$bill_dep

# Indeksowanie kolumn z []
nieloty[, 3] / nieloty[, 4]

# Indeksowanie kolumn z []
nieloty[, "bill_len"] / nieloty[, "bill_dep"]

# Stwórz nową kolumnę "dzielenie" w ramce danych nieloty na podstawie dzielenia bill_len przez bill_dep
nieloty$dzielenie <- nieloty$bill_len / nieloty$bill_dep

# Praca z mutate
# Stwórz kolumnę dzielenie_2 na podstawie podstawie dzielenia bill_len przez bill_dep
# Przypisz do ramki nieloty
nieloty <- dplyr::mutate(nieloty, dzielenie_2 = bill_len / bill_dep)

# Dwie nowe kolumny ze wskazaniem pozycji
# kolumna "dodawanie" - flipper_len dodać body_mass; kolumna "logarytm" - logarytm z bill_dep, wstawione po kolumnie species
# Dopisać do ramki nieloty
nieloty <- dplyr::mutate(
  nieloty,
  dodawanie = flipper_len + body_mass,
  logarytm = log(bill_dep),
  .after = species
)

# body_mass jest w gramach, policz body_mass jako kg - nadpisz w miejscu
nieloty <- dplyr::mutate(nieloty, body_mass = body_mass / 1000)

# W jednym poleceniu stwórz kolumnę masa_kg oraz masa_kg_zaokr (zaokrąglij do 1 miejsca po przecinku)
nieloty <- dplyr::mutate(
  nieloty,
  masa_kg = body_mass,
  masa_kg_zaokr = round(masa_kg, 1)
)

# Stwórz kolumnę o nazwie "zrodlo" której wartość to "Palmer Station"
nieloty <- dplyr::mutate(nieloty, zrodlo = "Palmer Station")

# To zwróci błąd
dplyr::mutate(nieloty, jakas_kolumna = c(1, 2))

# Usunięcie kolumny
# Przez dplyr::select() - bez nadpisywania
# Z ramki nieloty usuń dzielenie_2
dplyr::select(nieloty, -dzielenie_2)

# Usunięcie kolumny
# Przez dplyr::mutate() - tutaj z nadpisaniem
# Z ramki nieloty trwale usuń dzielenie_2
nieloty <- dplyr::mutate(nieloty, dzielenie_2 = NULL)

# Mutowanie z porzuceniem
# Bez przypisywania
# Policz logarytm z bill_dep o nazwie "logarytm" i użyj argumentu .keep = "none"
dplyr::mutate(nieloty, logarytm = log(bill_dep), .keep = "none")

# 4 warianty .keep
dplyr::mutate(penguins, iloraz = bill_len / bill_dep, .keep = "all")
dplyr::mutate(penguins, iloraz = bill_len / bill_dep, .keep = "used")
dplyr::mutate(penguins, iloraz = bill_len / bill_dep, .keep = "unused")
dplyr::mutate(penguins, iloraz = bill_len / bill_dep, .keep = "none")

