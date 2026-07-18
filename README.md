# Przerwy od komputera (Delphi VCL)

Maly programik, ktory siedzi w zasobniku systemowym (tray) i przypomina
o przerwach:

- co **20 minut pracy** - dymek z przypomnieniem o krotkiej przerwie (~20 sekund),
- po kazdej **pelnej godzinie pracy** (60 min) - dymek z przypomnieniem o dluzszej przerwie (~5 minut),
- kazde przypomnienie ma tez cichy, lagodny dzwiek systemowy (`SystemAsterisk`).

Licznik czasu pracy **pauzuje na czas trwania przerwy** (20 s / 5 min), wiec
kolejny dymek pojawia sie realnie po (20 min pracy + 20 s przerwy) = 20:20,
a po godzinie po (60 min pracy + 5 min przerwy) = 65 minut. Kliknieca
"Testuj..." w menu tray tylko pokazuja dymek na probe i nie pauzuja licznika.

## Zawartosc
- `PrzerwyOdKomputera.dpr` - plik projektu
- `MainUnit.pas` - logika (timer + dymek + dzwiek)
- `MainUnit.dfm` - formularz (ukryty, tylko ikona w tray)
- `PrzerwyOdKomputera.dproj` - plik projektu RAD Studio

## Instalacja
1. Otworz `PrzerwyOdKomputera.dproj` w Delphi / RAD Studio (File -> Open Project).
   Przy pierwszym budowaniu IDE samo dogeneruje brakujacy plik `.res`
   (ikona + manifest), to normalne.
2. Nacisnij F9 (Run) albo skompiluj (Ctrl+F9) i uruchom `.exe`.
3. Program nie pokazuje zadnego okna - dziala wylacznie z ikony w zasobniku
   systemowym (obok zegara).

## Uzywanie
- Klik prawym na ikonie w tray -> menu:
  - **Testuj krotka przerwe (20 s)** - wymusza natychmiastowy dymek testowy,
  - **Testuj dluga przerwe (5 min)** - jak wyzej, dla dluzszej przerwy,
  - **Zakoncz** - zamyka program.
- Po uruchomieniu pojawi sie jeden dymek powitalny informujacy, ze program dziala.

## Uwaga o czasie wyswietlania dymka
Windows (od Vista wzwyz) sam decyduje, jak dlugo dymek/powiadomienie jest
widoczne (zwykle kilka-kilkanascie sekund, zalezne od ustawien systemowych
Ulatwienia dostepu -> "Czas wyswietlania powiadomien"). Aplikacja nie moze
tego wymusic na sztywno - dlatego "20 sekund" i "5 minut" to sugerowany
czas samej przerwy (opisany w tresci dymka), a nie gwarantowany czas
wyswietlania powiadomienia na ekranie.

## Skrot w Menu Start
Skrot "Przerwy od komputera" jest juz dodany do Menu Start (widoczny w
wyszukiwarce Windows / kafelkach). Jesli przeniesiesz `.exe` w inne miejsce,
usun stary skrot i stworz nowy wskazujacy na aktualna lokalizacje pliku.

## Automatyczne uruchamianie z Windowsem (opcjonalnie)
Jesli chcesz, zeby program startowal razem z Windowsem, umiesc skrot do
skompilowanego `.exe` w folderze:
`%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup`

## Chcesz zmienic interwaly?
W `MainUnit.pas` na gorze sekcji `implementation` sa stale:
```pas
SHORT_BREAK_INTERVAL_SEC = 20 * 60; // krotka przerwa co X minut
LONG_BREAK_INTERVAL_SEC  = 60 * 60; // dluzsza przerwa po pelnej godzinie
```
Wystarczy zmienic liczby minut (np. `15 * 60`) i przekompilowac.
