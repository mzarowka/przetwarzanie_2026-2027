# Ładowanie paczek
library(tidyverse)

# Ładowanie danych
pingu <- penguins

# Zmiana nazw kolumn i pochodne: dplyr::rename()

# Składnia funkcji rename (i mutate) rename(dane, NOWA = STARA)

# Zmiana pojedynczej nazwy, zmień species na gatunek
pingu <- dplyr::rename(pingu, gatunek = species)

# Zmiana nazwy w oryginalnej ramce - do wywoła błąd
dplyr::rename(penguins, species = gatunek)

# Zmiana dwóch nazw kolumn, wyspa oraz dlugosc_dzioba
pingu <- dplyr::rename(pingu, wyspa = island, dlugosc_dzioba = bill_len)

# Zmiana nazwy w penguins, island zamien na species - to wywoła błąd
dplyr::rename(penguins, species = island)

# Wykorzystanie wektora z nazwami (słownik)
# Wektor stringów bez nazw
nazwy <- c("kot", "fotel")

# Wektor (stringów) nazwany
nowe_nazwy <- c(plec = "sex", rok = "year", waga = "weight")

# all_of - wszystkie wartości musza istnieć - to da błąd
dplyr::rename(penguins, dplyr::all_of(nowe_nazwy))

# any_of - wybrane wartości - to powinno działać
dplyr::rename(penguins, dplyr::any_of(nowe_nazwy))

# Zmiana nazw za pomocą funkcji
# dplyr::rename_with()

# Zmiana wszystkich nazw w pingu na pisane wielką literą
pingu <- dplyr::rename_with(pingu, \(x) toupper(x))

# Zmiana GATUNEK, WYSPA i DLUGOSC_DZIOBA na małe - tolower
pingu <- dplyr::rename_with(
  pingu,
  \(x) tolower(x),
  c(GATUNEK, WYSPA, DLUGOSC_DZIOBA)
)

# Zmiana wszystkich kolumn numerycznych na pisane małą literą
pingu <- dplyr::rename_with(
  pingu,
  \(x) tolower(x),
  dplyr::where(\(y) is.numeric(y))
)

# Zamiana wszystkich nazw kolumn na pisane małą literą - dplyr::everything() to wartość domyślna
pingu <- dplyr::rename_with(pingu, \(x) tolower(x), dplyr::everything())

# "sklejanie" tekstu - funkcja paste i paste0
jeden <- "jeden"
dwa <- "dwa"
# paste pracuje z dowolnym separatorem tekstu, domyślnie spacja
paste(jeden, dwa)

# paste0 wykorzystuje pusty separator - brak
paste0(jeden, dwa)

# Zdefinuj nowy wektor, trzy wyrazy
kasztan <- c("budyń", "wiewiór", "drzewko")

# Do każdego wyrazu w kasztanie dodaj słowo mniam
paste(kasztan, "mniam")

# Dopisz jednostkę pomiaru "_mm" do kolumn
# z pomiarami długości i głębokości
# - kolumny zakończone na "_len" i "_dep"
pingu <- dplyr::rename_with(
  pingu,
  \(x) paste0(x, "_mm"),
  dplyr::ends_with(c("_len", "_dep"))
)

# Zamień w nazwach wszystkie podkreślenia "_" na kropkę "."
# stringr - paczka do pracy z tekstem w tidyverse
# stringr::str_replace(obiekt, "dopasowanie", "zmiana")
# Wykonaj bez nadpisywania w penguins
dplyr::rename_with(penguins, \(x) stringr::str_replace(x, "_", "."))

# Zmiana kolejności kolumn w ramce danych
# dplyr::relocate()

# .before = przenieś PRZED
# .after = przenieś ZA

# Zmień pozycję dlugosc_dzioba - przenieś przed wyspa
pingu <- dplyr::relocate(pingu, dlugosc_dzioba, .before = wyspa)

# Zmień pozycję wszystkich kolumn zawierających "e"
# tak aby były po kolumnie gatunek
pingu <- dplyr::relocate(pingu, dplyr::contains("e"), .after = wyspa)
