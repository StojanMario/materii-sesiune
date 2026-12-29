# materii-sesiune

Site pentru organizat materia de învățat în sesiune. Fiecare materie este un caiet cu data examenului și două secțiuni: „Cursuri originale” și „PDF de învățat”. PDF-urile se citesc în pagină, iar site-ul ține minte pagina la care ai rămas.

Tot codul este în `index.html`, fără pași de build. PDF-urile sunt afișate cu [pdf.js](https://mozilla.github.io/pdf.js/).

## Unde rulează

Site-ul este făcut ca artifact pe claude.ai și folosește două funcții ale platformei:

- `db`: materiile, fișierele și progresul (`subjects`, `files`)
- `assets`: PDF-urile și pozele încărcate, cel mult 32 MB fiecare

Deschis în altă parte (local sau pe GitHub Pages), pagina se vede, dar nu poate încărca sau salva materii.

Datele și fișierele personale nu sunt în acest repository.
