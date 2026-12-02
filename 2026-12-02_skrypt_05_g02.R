# Paczki i dane
library(tidyverse)

# Dane
swars <- starwars

# Filtrowanie wierszy
# dplyr::filter()

# & i | - przeważnie wybory wektorowe

# Wybór jednego warunku, wzrost = 182 cm
dplyr::filter(swars, height == 182)

# Wszystkie knypki poniżej lub równe 70 cm
dplyr::filter(swars, height <= 70)

# Wybór z jednym warunkiem lub, wzrost poniżej 70 cm lub wzrost powyżej 220
dplyr::filter(swars, height < 70 | height > 220)

# Wybór z dwoma warunkami
# Wzrost powyżej 200 i masa poniżej 100
dplyr::filter(swars, height > 200 & mass < 100)

# Zapis z przecinkiem jest równoważny
dplyr::filter(swars, height > 200, mass < 100)

# Wybór wartości ze zdefiniowanego wektora
gatunki <- c("Human", "Droid")

# Wybór gatunku ludzie i droidy z ramki swars
dplyr::filter(swars, species %in% gatunki)

dplyr::filter(swars, species %in% c("Human", "Droid"))

dplyr::filter(swars, species == "Human" | species == "Droid")

# Wybór wszystkich gatunków spoza wektora gatunki
dplyr::filter(swars, !(species %in% gatunki))

# Ile pustych w kolumnach
colSums(is.na(swars))

# Wybór wszysktich postaci, które nie mają podanego wzrostu
dplyr::filter(swars, height == NA)

dplyr::filter(swars, is.na(height))

# Zachowaj tylko postaci, które mają masę
dplyr::filter(swars, !is.na(mass))

# tidyr::drop_na()

# Porzucenie WSZYSTKICH wierszy, gdzie są wartości NA
tidyr::drop_na(swars)

# Porzucenie wszystkich wierszy z uwzględnieniem kolumn
tidyr::drop_na(swars, mass)

# Postaci niskie (poniżej 100) LUB mają nieznany wzrost
dplyr::filter(swars, height < 100 | is.na(height))

# Filtrownie przez odrzucenie
# dplyr::filter_out()

# filter(): NA traktuje jak "nie zostawiaj"
# filter_out(): NA traktuje jak "nie wyrzucaj"

# Usuń postaci wysokie (powyżej 200) i lekkie (poniżej 100)
dplyr::filter_out(swars, height > 200 & mass < 100)

# Usuń postaci bardzo niskie (70) lub bardzo wysokie (220)
dplyr::filter_out(swars, height < 70 | height > 220)

# dplyr::when_any() i when_all()
dplyr::filter_out(swars, dplyr::when_any(height < 70, height > 220))

# Zmiana nazw kolumn
# dplyr::rename() oraz rename_with()
# Składania rename: rename(ramka, NOWA = STARA)

pingu <- penguins

# Przypisz do ramki pingu zmianę nazwy species na gatunek
pingu <- dplyr::rename(pingu, gatunek = species)

# Zamień, permanentnie, nazwy odpowiednich kolumn na wyspa oraz dlugosc_dzioba w jednej funkcji, nie rozbijaj na dwie funkcje. Raz. Pojedyncze rename.

# ____  _____ ____  __  __    _    _   _ _____ _   _ _____ _   _ ___ _____ 
#|  _ \| ____|  _ \|  \/  |  / \  | \ | | ____| \ | |_   _| \ | |_ _| ____|
#| |_) |  _| | |_) | |\/| | / _ \ |  \| |  _| |  \| | | | |  \| || ||  _|  
#|  __/| |___|  _ <| |  | |/ ___ \| |\  | |___| |\  | | | | |\  || || |___ 
#|_|   |_____|_| \_\_|  |_/_/   \_\_| \_|_____|_| \_| |_| |_| \_|___|_____|

pingu <- dplyr::rename(pingu, wyspa = island, dlugosc_dzioba = bill_len)

# Nazwij kolumnę species jako island
# To dałoby błąd!

# Zmiana nazwy na podstawie istniejącego wektora
# Wektor musi być nazwany
nowe_nazwy <- c(plec = "sex", rok = "year", waga = "body_mass")

c("sex", "year", "weight")

# all_of oraz any_of
dplyr::rename(penguins, dplyr::all_of(nowe_nazwy))
