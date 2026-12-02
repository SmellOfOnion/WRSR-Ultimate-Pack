# Tory bez układarki — mod DLL do Workers & Resources: Soviet Republic

Tory mogą układać sami robotnicy obecni na placu budowy; zestaw do budowy torów (układarka) tylko przyspiesza.
Wtyczka TESMIO API 4, ładowana przez Republic Mod Loader. Trzy tryby w jednym DLL, wybierane w INI.

Stan na 2026-10-12: **tryb 3 potwierdzony w grze** — biuro budowy kolei bez zestawu ma 20 miejsc pracy, a jego
pracownicy budują tor po aktywowaniu budowy odcinka (log: „biur kolejowych 1, robotników w biurach 20").
Test poza grą przechodzi we wszystkich konfiguracjach (17, 18, 22, 25 i 19 sprawdzeń).
Nie sprawdzone w grze: tryby 1 i 2, zachowanie po zakupie układarki, `auto_materials` 0 i 1.
Nie zrobione: animacja robotników przy torze.

## Co jest w folderze

| Ścieżka | Zawartość |
|---|---|
| `do gry\plugins\` | `RailManualLaying.dll`, `RailManualLaying.ini`, `RailManualLaying.rml.json` — to trafia do RML |
| `src\rail_manual_laying.cpp` | kod wtyczki |
| `src\test_harness.cpp` | test poza grą |
| `build.bat` | budowanie (MSVC Build Tools 18, x64, statyczny CRT) |

## Jak gra buduje tory (SOVIET64.exe 1.1.1.9, SHA-256 `296644a9…e6841b8`)

- Odcinek toru ma jedną fazę budowy: typ 10 (`RAILWAY_LAYING`), tworzoną w `0x3C0FE7` (generator faz infrastruktury
  `0x3BED90`). Wymagania fazy to materiały (żwir, deski albo prefabrykaty, stal) i zasób `workers` — roboczodni.
  Z sumy roboczodni wynika pojemność placu: `+0x62C` = co najmniej 50 robotników (`0x3BE8FC`).
- Aktualizacja budowy to funkcja `0x159070(świat, plac, …)`. Postęp placu `+0x604` (0…1), bieżąca faza `+0x634`.
- **Ścieżka ogólna** (`0x15A001`, budynki i infrastruktura niekolejowa): limit postępu = najmniejszy stosunek
  dostarczono/potrzeba wśród materiałów; praca = suma wydajności robotników z listy `+0xBC0` (do `+0x62C` osób)
  plus dla każdego pojazdu z listy `+0xC70`, który dojechał: `SkutecznośćMaszynyWFazie(faza, umiejętność)` ×
  wartość umiejętności (`0x10C2B0`; dla fazy 10: układarka 0x1A → 1,0, dźwigi kolejowe 0x16 i 0x1C → 1,0).
- **Place kolejowe** (`definicja+0x12C == 1`) tę ścieżkę omijają (`0x1594C6`):
  - bez pojazdu na liście: `je 0x159FF5` — plac jest pomijany, postęp stoi niezależnie od robotników;
  - z pojazdem: ścieżka pojazdu (`0x1594EE`): pierwszy pojazd jedzie po odcinku, praca = wydajność robotników
    jadących w pojeździe × trzeci parametr umiejętności, materiał ubywa z ładunku pojazdu (`+0x3B8`) i jest
    dopisywany do „dostarczono" placu.
- Układarka UK-25 w plikach gry: `$SKILL_CONSTRUCTION_RAIL_TRACK_LAYER 175 30 5`.

## Jak działa wtyczka

Dwie łatki w jednym miejscu (11 bajtów od `0x1594E8`), obie tylko dla placów w fazie typu 10:

1. `je 0x159FF5` (brak pojazdu) prowadzi do stubu A: jeśli na placu są robotnicy, plac idzie ścieżką ogólną.
2. Początek ścieżki pojazdu (`0x1594EE`) prowadzi do stubu B — zakładany tylko w trybie 2 albo z opcją
   `manual_while_layer_travels`.

Stuby zachowują wszystkie rejestry ulotne i pytają funkcję `Decide(plac, czySąPojazdy)` w DLL.

| | `mode = 1` | `mode = 2` |
|---|---|---|
| brak pojazdu, są robotnicy | robotnicy układają tory | robotnicy układają tory |
| układarka przypisana | oryginalna ścieżka pojazdu | ścieżka ogólna: robotnicy + maszyny się sumują |
| materiał | z placu (dowieziony), a przy układarce z jej ładunku | z placu; ładunek układarki, która dojechała, jest przenoszony na plac |
| elektryfikacja, tunele | bez zmian | bez zmian |

### Tryb 3 — robotnicy z biura budowy kolei (domyślny w INI od 2026-10-12)

Zamówienie użytkownika: „jeśli w biurze budowy kolei nie ma zestawu do budowy torów, pracownicy budują tak czy siak,
a po zakupie zestawu dodaje on ich siły".

- Plac w fazie 10 zawsze idzie ścieżką ogólną (jak tryb 2, razem z przenoszeniem ładunku układarki na plac).
- Praca doliczana wirtualnie: robotnicy obecni w biurach typu 28 (`TYPE_CONSTRUCTION_OFFICE_RAIL`) z listy biur
  przypisanych do placu (`plac+0x880..+0x888`; typ budynku: `budynek+0x318` → `definicja+0x360`; obecni robotnicy:
  `budynek+0xBC0..+0xBC8`). Robotnicy nie jadą na plac — liczy się ich obecność w biurze.
- Robotnicy biura dzielą się równo między place, które korzystały z biura w poprzednim obiegu aktualizacji;
  wynik jest ograniczony pojemnością placu `+0x62C`.
- Układarka, która dojechała: gra dolicza jej wartość umiejętności (UK-25: 175), wtyczka dolicza jej załogę
  (`pojazd+0x4C8..+0x4D0`).
- Trzecia łatka: `0x15A39D` (po zsumowaniu pracy robotników z placu) prowadzi do stubu C, który dodaje do `xmm7`
  wartość przygotowaną przez `Decide` i ją zeruje. Dla wszystkich innych placów dodaje 0.
- Materiał: do torów nie ma dojazdu z drogi (informacja użytkownika), więc bez układarki nic go nie dowiezie.
  `auto_materials`: 0 = tylko z ładunku układarki; 1 = zawsze dopisywany za darmo; 2 (domyślnie) = dopisywany za darmo
  tylko, gdy żadne biuro kolei odcinka nie ma układarki na liście swoich pojazdów (`biuro+0xC70`).
  Skutek uboczny wartości 2: dopóki biuro nie ma układarki, tory nie kosztują materiału.
- Z tego samego powodu tryby 1 i 2 (robotnicy dowiezieni na plac) są w praktyce bezużyteczne — zostają w kodzie.

- Czwarta łatka (po pierwszym teście w grze): biuro budowy kolei bez pojazdów ma w oryginale 0 miejsc pracy.
  `0x140170(świat, budynek)` dla typu 28 ustawia `budynek+0xDEC` = suma drugiego parametru umiejętności pojazdów
  biura (UK-25: 30). Łatka w `0x1401F5` dodaje do tej sumy `office_base_workers` (domyślnie 20). Test poza grą
  wykonuje tę funkcję gry na sztucznym biurze: 0 → 20, inny typ budynku bez zmian.

Pierwszy test w grze (2026-10-12 16:20): wtyczka załadowana, gra stabilna, zero zdarzeń — biuro bez zestawu nie miało
pracowników. Od tej wersji `log_events = 2` daje diagnostykę (linie `RailManualLaying diag`).

Niepewne założenie trybu 3: że lista `+0xBC0` w działającym biurze to pracownicy obecni w budynku (tak jest na placu
budowy; dla gotowego budynku nie potwierdzone). Log pokazuje liczbę „robotników w biurach" — jeśli jest 0 przy
obsadzonym biurze, to pole jest inne.

**Animacja robotników przy torze — nie zrobiona.** Robotnicy w trybie 3 są liczeni wirtualnie, nie ma ich na placu,
więc gra nie ma kogo rysować. Animacja jak przy drodze wymaga prawdziwych osób na liście placu `+0xBC0`
(tryby 1 i 2 z dowozem autobusem — czy gra je wtedy rysuje przy torze, do sprawdzenia w grze) albo przenoszenia
osób z biura na plac funkcją gry, której nie zidentyfikowano.

Bezpieczniki: znacznik czasu i rozmiar obrazu gry, porównanie 94 oryginalnych bajtów bloku oraz celów skoków;
przy niezgodności wtyczka nic nie zmienia. Błąd odczytu obiektu gry w `Decide` wyłącza wtyczkę do końca sesji.
Zapis gry nie jest zmieniany — po wyłączeniu wtyczki budowa wraca do zasad oryginalnych.

## Test poza grą

`build\test_harness.exe <SOVIET64.exe> <dll> <mode> <manual_while_layer_travels> <plik zrzutu>` mapuje plik gry,
ładuje wtyczkę z podstawionym API, sprawdza założone łatki i decyzje na sztucznym placu (robotnicy, fazy 10 i 16,
pojazd w drodze i na miejscu, przeniesienie ładunku, bezpiecznik). Zrzut stubów sprawdzony disasemblerem.

Test nie obejmuje działania w grze: funkcja `0x159070` nie jest wykonywana.

## Co trzeba sprawdzić w grze

1. Czy biuro budowy (drogowe) przywozi robotników na plac torów. Funkcja zapotrzebowania `0x1544A0` zgłasza
   potrzebę robotników dla każdej fazy z wymaganiem `workers`, więc powinno — ale tylko gdy plac jest w zasięgu
   biura i dostępny z drogi.
2. Czy ciężarówki biura dowożą materiał na plac torów. Bez materiału na placu robotnicy nie ruszą.
3. Tryb 1: co się dzieje, gdy układarka przyjeżdża na częściowo ułożony odcinek (gra ma na to gałąź `0x159540`).
4. Tryb 2: czy układarka po dojechaniu jest liczona jako maszyna (warunek dojazdu `+0x768`) i czy odjeżdża po
   zakończeniu fazy.
5. Wygląd toru w trakcie budowy bez przejazdu pojazdu.

Log wtyczki trafia do logu RML (`rml\logs\rml-runtime.log`, wpisy `RailManualLaying`): linia „aktywny" przy starcie
oraz pierwsze 5 zdarzeń każdego rodzaju.

## Instalacja (RML)

Skopiować trzy pliki z `do gry\plugins\` do
`S:\SteamLibrary\steamapps\workshop\content\784150\3787969749\rml\plugins\`, w launcherze RML odświeżyć listę
i włączyć RailManualLaying. Tryb zmienia się w skopiowanym INI; po zmianie trzeba uruchomić grę ponownie.

## Zgodność

- Tylko gra 1.1.1.9; po aktualizacji gry wtyczka odmówi działania.
- `temporary_track` hookuje m.in. generator faz `0x3BED90`, nie funkcję `0x159070` — miejsca się nie pokrywają.
  Czy tor tymczasowy też ma fazę typu 10 (i czy wtyczka go obejmie), nie sprawdzano.
- RML zgłosi ostrzeżenie „PLUGIN DIRECT CODE CHANGE" — wtyczka łata kod gry sama, jak camera czy walking.
