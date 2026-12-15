# Thelma — videoannonser fra din egen stemme

Thelma er oppkalt etter Thelma Schoonmaker, som har klippet hver Scorsese-film
siden Raging Bull og sier at hun klipper med ørene, ikke med øynene.

Du snakker inn en historie, eller filmer deg selv på mobilen. Thelma
transkriberer det du sa ord for ord, foreslår bilder som passer til det du
sier, legger dem der ordene faller, tekster hele filmen og leverer en ferdig MP4.

**Problemet den løser:** Videoannonser tar en dag. Du skriver manus, filmer,
finner stockvideo som nesten passer, klipper, gir opp, og publiserer den du
hadde fra før.

Manuset er ofte selve problemet. Det du sier foran kamera, er noe annet enn
det som sto på arket, og de beste linjene er de som ikke var planlagt. Derfor:
stemmen først, bildene etterpå.

## Du trenger ikke kjøpe noe først

Første gang du sier «thelma», spør hun hva du allerede har. Hun forklarer hver
jobb som skal gjøres og hvorfor, og bruker programmene du betaler for fra før
der de kan gjøre jobben. Svarene lagres i `oppsett.md`, så du blir bare spurt
én gang.

| Jobb | Hvorfor | Standard i skriptene | Kan du bruke noe du har? |
|---|---|---|---|
| Transkribering | Kutt og teksting legges på ordene | Whisper hos fal.ai | Ja, alt som gir tidspunkt per ord |
| Rendring | Setter sammen filmen til én MP4 | ffmpeg (gratis) | Trengs alltid, koster ingenting |
| B-roll | Bilder som viser det du sier | Genererte klipp hos fal.ai | Ja: egne opptak, stockvideo eller en annen videogenerator |
| Finpuss | Flytte et kutt selv | CapCut (gratis) | Ja, eller hopp over |
| Lydrens | Bare ved romklang og støy | fal.ai | Ja, eller hopp over |
| Musikk | Lav bakgrunnsmusikk | Generert hos fal.ai | Ja, musikk du har lisens til |
| Levering | Der filene skal ligge | En mappe på maskinen | Ja, skylagringen du bruker |

Det minste som trengs for å starte, er Claude Code, ffmpeg og én måte å
transkribere på.

## Hva Thelma gjør

- Transkriberer opptaket med tidspunkt per ord
- Foreslår 2–3 b-roll og 3–5 tekstlinjer per film, og lager ingenting før du sier ja
- Klipper bort pauser og omstarter, legger b-roll inn på ordet, full teksting og sluttkort
- Måler pauser og «eh» i lyden (`stram.py`) i stedet for å klippe på øyemål, og
  transkriberer den ferdige filmen for å oppdage ord som ble klippet bort
- Åpner på bevegelse, med teksten i første bilde
- Levende tekst: stor tekst som hopper rundt, en huskelapp som hukes av, eller TV-grafikk
- Tre utgaver av hver annonse: ren, med b-roll, og en rask «vekker»
- Følger ansiktet når du går med kameraet (`ansikt.swift`, Mac)
- Teksting på andre språk fra samme film

**Hva Thelma aldri gjør:** lager eller kjøper noe før du har sagt ja, ber deg
kjøpe et program du ikke trenger, setter tekst eller tall inn i genererte
bilder, eller sakter ned bildene for å fylle tid.

## Kom i gang

1. Opprett `.claude/skills/videoannonse/` og legg inn `SKILL.md` og skriptene.
2. Installer ffmpeg med libass.
3. Si «thelma», og svar på spørsmålene om hva du har.
4. Bruker du standardoppsettet: lag en konto på fal.ai, kopier `.env.example`
   til `.env` og legg inn `FAL_KEY`. Legg aldri `.env` i git.
5. Kjør selvtestene: `python3 video.py --demo`, `python3 transkriber.py --demo`
   og `python3 render_annonse.py --demo`. Alle skal si «demo ok».
6. Film deg selv i tretti sekunder om noe du er lei av i jobben din. Ikke
   skriv manus. Gi fila til Thelma.

Bruker du CapCut, trenger du også
[VectCutAPI](https://github.com/sun-guannan/VectCutAPI) klonet til
`~/capcutapi` med egen `.venv`. CapCut leser prosjektlista bare når programmet
starter, så avslutt og åpne det igjen for å se nye prosjekter.

Skriptene er skrevet på Mac. `ansikt.swift` og fontene i levende tekst virker
bare der.
