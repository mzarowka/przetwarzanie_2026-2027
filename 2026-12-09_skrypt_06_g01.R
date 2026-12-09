# Paczki i dane
library(tidyverse)

# Dane - dalej pingwiny
pingu <- penguins

# Zmiany nazw z wykorzystaniem funkcji tekstowych
# dplyr::rename_with()

# Zmiana wszystkich nazw kolumn na pisane wielką literą
# Z przypisaniem do pingu
pingu <- dplyr::rename_with(pingu, \(x) toupper(x))

# Zmień nazwy kolumn species, island i bill_len na pisane małą literą
# tolower()
# Przypisz do pingu
pingu <- dplyr::rename_with(pingu, \(x) tolower(x), c(SPECIES, ISLAND, BILL_LEN))

# Zmień nazwy wszystkich kolumn numerycznych na pisane małą literą
# Przypisz do pingu
pingu <- dplyr::rename_with(pingu, \(x) tolower(x), dplyr::where(\(x) is.numeric(x)))

# Zamień wszystkie nazwy kolumn na pisane małą
# Przypisz do pingu

# Sklejanie tekstu
# Wektor z wyrazami
kokos <- c("kaktus", "ananas", "mleko")

# Wektor numer
kamien <- c("sciana", "beton", "ekran")

# Sklejanie tekstu w wektorach
paste(kokos, kamien)

# Tu z domyślnym separatorem " "
paste(kokos, "cm3")

# Tu zmieniony separator
paste(kokos, "cm3", sep = "_")

# paste0() - brak separatora
paste0(kokos, "_cm3")
# Tożsame z
paste(kokos, "_cm3", sep = "")

# Dopisz jednostki (_mm) do nazw wszystkich kolumn z pomiarami metrycznymi długości
# Bez przypisywania
dplyr::rename_with(pingu, \(x) paste0(x, "_mm"), dplyr::ends_with(c("_len", "_dep")))

# Zmiana znaków/wzoru znaków
# stringr::str_replace() - zmienia PIERWSZE wystąpienie wzorca
# stringr::str_replace_all() - zmienia WSZYSTKIE wystąpienia wzorca
# Zmień wszystkie podkreślenia na kropki (pierwsze wystąpienie w nazwie)
dplyr::rename_with(pingu, \(x) stringr::str_replace(x, "_", "."))

# Przenoszenie kolumn w ramce danych
# dplyr::relocate()
# .after = lub .before = 

# Przenies bill_len przed island
# Z przypisaniem do pingu
pingu <- dplyr::relocate(pingu, bill_len, .before = island)

# Przenieś wszystkie kolumny, ktore mają w nazwie "e" po kolumnie species
pingu <- dplyr::relocate(pingu, contains("e"), .after = species)

# Przenieś wszystkie kolumny o typie factor (czynniki) na początek
# Przeniesienie na początek oznaczka brak argumentów .before/.after
dplyr::relocate(pingu, where(\(x) is.factor(x)))

# Sortowanie alfabetyczne
dplyr::relocate(pingu, order(colnames(pingu)))
