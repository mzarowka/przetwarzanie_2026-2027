# Paczki i dane
library(tidyverse)

# Dane
swars <- starwars

# Filtrowanie danych - wybór wierszy
# dplyr::filter()

# Wybór na podstawie jednego warunku, postaci o wzroście dokładnie 182
dplyr::filter(swars, height == 182)

# Wybierze wszystkie wiersze gdzie wzrost jest poniżej lub równy 70
dplyr::filter(swars, height <= 70)

# Wybierz wszystkie wiersze gdzie wzrost jest poniżej 70 lub wzrost jest powyżej 220
dplyr::filter(swars, height < 70 | height > 220)

# Wybierz wszystkie wiersze, gdzie wzrost jest powyżej 200 a masa poniżej 100
dplyr::filter(swars, height > 200 & mass < 100)
# W przypadku logicznego "i" (&) przecinek jest tożsamy
dplyr::filter(swars, height > 200, mass < 100)

# Zdefiniuj wektor z dwoma gatunkami - Human i Droid, nazwij go gatunki
gatunki <- c("Human", "Droid")

# Wybierz te wiersze gdzie gatunek zawiera się w wektorze gatunki
# Operator "w" %in%
dplyr::filter(swars, species %in% gatunki)

# Równoważne
dplyr::filter(swars, species %in% c("Human", "Droid"))

# Równoważne
dplyr::filter(swars, species == "Human" | species == "Droid")

# Wybierze wszystkie postaci, które nie są Human i Droid
dplyr::filter(swars, !(species %in% c("Human", "Droid")))

# Szybkie podsumowanie wartości pustych w ramce danych
colSums(is.na(swars))

# Zachowaj te wiersze gdzie wzrost jest równy NA (wzrostu nie podano)
# To zwróci pustą ramkę
dplyr::filter(swars, height == NA)

# To zwróci wartości NA
dplyr::filter(swars, is.na(height))

# Znajdź wszystkie postaci, które mają masę
dplyr::filter(swars, !is.na(mass))

# Porzucanie danych NA z ramki danych
# tidyr::drop_na()

# Porzucenie WSZYSTKICH NA
tidyr::drop_na(swars)

# Porzucenie NA na podstawie wybranych kolumn
tidyr::drop_na(swars, mass)

# Porzucenie wierszy na podstawie znanej logiki
# dplyr::filter_out()
# filter(): NA traktuje jako "nie zostawiaj"
# filter_out(): NA traktuje jako "nie wyrzucaj"

# Usuń postaci wysokie (powyżej 200) i lekkie (poniżej 100) jednocześnie
dplyr::filter_out(swars, height > 200 & mass < 100)

# Podobnie jak w filter, równoważne z:
dplyr::filter_out(swars, height > 200, mass < 100)

# Usuń postaci bardzo niskie (mniej niż 70) lub bardzo wysokie (więcej niż 220)
dplyr::filter_out(swars, height < 70 | height > 220)

# dplyr::when_any() dplyr::when_all()
# Dla LUB
dplyr::filter_out(swars, dplyr::when_any(height < 70, height > 220))

# Zmiana nazw w ramkach danych
# dplyr::rename() oraz dplyr::rename_with()
# dplyr::rename(dane, NOWA = STARA)

# Dane z pingwinami
pingu <- penguins

# Zamień kolumnę species na gatunek z przypisianiem do pingu
pingu <- dplyr::rename(pingu, gatunek = species)

# Zmienń nazwy odpowiednich kolumn na wyspa oraz dlugosc_dzioba i nadpisz ramkę pingu
pingu <- dplyr::rename(pingu, wyspa = island, dlugosc_dzioba = bill_len)

# To da błąd
dplyr::rename(penguins, island = species)

# Wykorzystanie nazwanego wektora do zmiany nazw
nowe_nazwy <- c(rok = "year", waga = "body_mass")

# any_of oraz all_of w rename
dplyr::rename(pingu, dplyr::any_of(nowe_nazwy))
