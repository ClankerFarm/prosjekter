# prosjekter

ClankerFarm sine prosjekter, ett per mappe. Vi bygger dem for oss selv.

## Prosjekter

| Prosjekt | Hva | Hvor |
|---|---|---|
| ExcelKeyTips | KeyTips i nedtrekksmenyene i Excel for Mac | Eget repo: [ClankerFarm/ExcelKeyTips](https://github.com/ClankerFarm/ExcelKeyTips) |

ExcelKeyTips ligger i eget repo fordi appen oppdaterer seg selv fra releasene der.

## Nytt prosjekt

1. Lag en mappe i roten med små bokstaver og bindestrek, for eksempel `budsjett-app/`.
2. Legg i den en `README.md` (hva, hvordan bygge, teste og kjøre) og en kjørbar `ci.sh` som
   bygger og tester prosjektet (`chmod +x ci.sh`).
3. Skal prosjektet bygges på Mac, legg en tom fil `.ci-macos` i mappen. Ellers bygges det på Linux.
4. Legg prosjektet til i tabellen over, i samme PR.

## CI

`.github/workflows/ci.yml` kjører `ci.sh` bare for prosjektene som er endret i en PR. Endres noe
under `.github/`, kjøres alle. Jobben `ci` til slutt kjører alltid og er statussjekken `main`
krever.

## Releaser

Ingen ennå. Trenger et prosjekt releaser, får taggene prosjektnavnet først:
`<prosjekt>-vX.Y.Z`, slik at releaser fra ulike prosjekter ikke blandes.

## Lisens

[PolyForm Strict 1.0.0](LICENSE.md): du kan laste ned og bruke koden til ikke-kommersielle formål,
men ikke endre den eller dele den videre.
