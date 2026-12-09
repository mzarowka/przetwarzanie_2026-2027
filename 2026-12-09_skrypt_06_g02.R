# Paczki itd
library(tidyverse)

# Dane z pingwinami
pingu <- penguins

# Zmiana nazw kolumn za pomocą funkcji
# dplyr::rename_with()

# Zmień wszystkie nazwy w pingu na pisane wielką literą
# Z przypisaniem do pingu
pingu <- dplyr::rename_with(pingu, \(x) toupper(x))

# Z przypisaniem do pingu
# Zmień nazwy kolumn island, species i bill_len na pisane małą
# tolower()
pingu <- dplyr::rename_with(pingu, \(x) tolower(x), c(ISLAND, SPECIES, BILL_LEN))

# Zamień wszystkie nazwy na pisane małą literą
# Przypisz do pingu
pingu <- dplyr::rename_with(pingu, \(x) tolower(x))

# Zamień jeszcze raz wszystko na wielkie
pingu <- dplyr::rename_with(pingu, \(x) toupper(x))

# Zamień nazwy wszystkich kolumn numerycznych na pisane małą literą
# Przypisz do pingu
pingu <- dplyr::rename_with(pingu, \(x) tolower(x), dplyr::where(\(x) is.numeric(x)))

# Zamień wszystkie nazwy na pisane małą literą
# Przypisz do pingu
pingu <- dplyr::rename_with(pingu, \(x) tolower(x))

# Sklejanie tekstu w R
# Zdefiniuj wektor z wyrazami
komputer <- c("myszka", "oko", "kot")

# paste() oraz paste0()
paste(komputer, "klawiatura")

# Drugi wektor z trzema wyrazami
trzynascie <- c("okulary", "kompot", "ekran")

# Sklejanie istniejących wektorów
paste(komputer, trzynascie)

# paste0
paste0(komputer, trzynascie)

paste(komputer, trzynascie, sep = "")

# Dopisz do wszystkich nazw z pomiarami długosci (milimetry) jednostkę "_mm"
# Przypisz do pingu
dplyr::rename_with(pingu, \(x) paste0(x, "_mm"), dplyr::ends_with(c("len", "dep")))

# Zmień wszystkie podkreślenia na kropki
# stringr::str_replace()
# Nie trzeba przypisywać do pingu
dplyr::rename_with(pingu, \(x) stringr::str_replace(x, "_", "."))

# Zmiana kolejności kolumn
# dplyr::relocate()

# .after oraz .before kontrolują miejsce przeniesienia
# Przenieś bill_len przed island
# Przypisz do pingu
dplyr::relocate(pingu, bill_len, .before = island)

# Przenieś wszystkie kolumny, które mają w nazwie "e" po kolumnie species
# Przypisz do pingu
dplyr::relocate(pingu, dplyr::contains("e"), .after = species)

# Przenieś wszystkie kolumny z czynnikiami (factor) na początek ramki
# Przeniesienie na początek nie potrzebuje .after lub .before
dplyr::relocate(pingu, dplyr::where(\(x) is.factor(x)))
