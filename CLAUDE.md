# CLAUDE.md

Ett prosjekt per mappe i roten. Les prosjektets egen `README.md` (og `CLAUDE.md` hvis den finnes)
før du endrer noe i det, og hold endringen innenfor den mappen.

- Bygg og test et prosjekt: `cd <prosjekt> && ./ci.sh`.
- Nytt prosjekt: følg «Nytt prosjekt» i `README.md`, og legg det til i tabellen der.
- Én PR rører ett prosjekt, med mindre endringen gjelder felles filer.
- Endrer du `.github/`, kjøres CI for alle prosjektene.
- Releaser, hvis noen: tagg `<prosjekt>-vX.Y.Z`.
- Lisensen er PolyForm Strict. Ikke ta inn kode fra andre med lisens som krever at vår kode
  deles under deres vilkår (for eksempel GPL) uten å spørre.

Følg ClankerFarm-standarden:
https://github.com/ClankerFarm/clanker-farm-standard/blob/main/plugins/clanker-workflow/working-habits.md

Kort:
- Spør før push til `main`, merge, sletting, endring av innstillinger og publisering.
- Commit og push bare når du blir bedt om det; lag gren først hvis du står på `main`.
- Aldri hemmeligheter eller ekte persondata i repo, kommandoer eller svar. Testdata er oppdiktet.
- Les tilstanden tilbake etter en endring.
