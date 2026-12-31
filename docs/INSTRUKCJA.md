# Solar Mesh SM1 — rewizja B

SM1 jest płytką bazową do zasilania zewnętrznego węzła radiowego. Sam laminat wymaga montażu modułów i elementów z BOM. Nie zawiera radia, anteny, akumulatora ani panelu. Ładowanie i przetwarzanie napięcia realizuje moduł U1. Nie trzeba programować samej płytki.

## Montaż i zworki

Patrz od strony elementów, z napisem MarauTech u góry. Raster J1 i J2 wynosi 5,08 mm, a listew 2,54 mm. Cztery otwory mają średnicę 3,2 mm i rozstaw 71,12 × 43,18 mm.

- J1 po lewej przyjmuje masę i plus panelu nominalnie 6 V. D1 ma pasek przy K po lewej. C2 ma plus po lewej.
- W U1 montuj wyłącznie wariant Adafruit BQ25185 z przetwornicą obniżającą do 3,3 V. Pin VIN i gniazdo USB-C mają być z lewej. Akumulator podłączasz do JST na module U1. Sprawdź mechaniczne podparcie modułu i izolację spodu.
- Wersja podstawowa działa bez U2. Załóż zworkę JP1. W wersji pomiarowej zamontuj Adafruit INA219 STEMMA QT z VCC po lewej i zdejmij JP1. Zwarta JP1 omija bocznik. Bez U2 i bez zworki nie będzie zasilania na J2.
- JP2 pozostaw otwartą. Zwarcie wyłącza przetwornicę, ale akumulator, dzielnik i ładowarka nadal mogą być pod napięciem. Przed zmianami odłącz wszystkie źródła.
- J2 po prawej ma kolejno masę i wyjście nominalnie 3,3 V. Podłączaj wyłącznie zgodne wejście zasilania radia. Nie podawaj tego napięcia na gniazdo akumulatora ani USB. Nie łącz równolegle źródeł zasilania.

## Pierwsze uruchomienie

Zacznij bez radia i akumulatora. Sprawdź zwarcia, diodę i polaryzację. Podaj zasilanie przez USB-C na U1 i zmierz J2 pod małym obciążeniem testowym. Osobno sprawdź J1 z zasilaczem 6 V z ograniczeniem prądowym. Sprawdź napięcie na VIN za diodą pod obciążeniem.

Dla ustawień fabrycznych U1 użyj chronionego pakietu 1S Li-ion lub LiPo 3,7 V, ładowanego do 4,2 V i dopuszczającego prąd ładowania co najmniej 1 A. Przed podłączeniem sprawdź miernikiem polaryzację JST. Nie używaj LiFePO4 przy takich ustawieniach. Przestrzegaj temperatur ładowania producenta i zapewnij odcięcie przy niedozwolonej temperaturze oraz nadmiernym rozładowaniu. Próby prowadź pod nadzorem. Przetwornica obniżająca może utracić stabilizację przy słabym akumulatorze. Sprawdź to przy impulsach nadawania przed użyciem w terenie.

## Pomiary

Opcjonalny program ESPHome uruchamia się na osobnym XIAO ESP32-S3 zasilanym przez USB. J3 od lewej to G — masa, A — GPIO1, C — GPIO6, D — GPIO5. Nie łącz szyn zasilania obu płytek. Podczas pomiarów oba układy powinny być zasilone. INA219 wymaga adresu 0x40 i bocznika 0,1 Ω.

W środowisku Python 3.12 uruchom z katalogu repozytorium

```sh
python -m pip install esphome==2026.12.3
python -m esphome run firmware/sm1.yaml
```

Wybierz port USB czytnika. Dzielnik R1 i R2 obniża napięcie pakietu dwukrotnie. Zweryfikuj wskazania miernikiem. INA219 mierzy gałąź odbiornika, a kalkulator na stronie wymaga średniego prądu całego układu pobieranego z akumulatora.

[Dokumentacja ładowarki](https://learn.adafruit.com/adafruit-bq25185-usb-dc-solar-charger-with-3-3v-buck-board/pinouts) · [Dokumentacja INA219](https://learn.adafruit.com/adafruit-ina219-current-sensor-breakout/pinouts)
