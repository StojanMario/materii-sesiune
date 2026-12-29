# materii-sesiune

Site pentru organizat materia de învățat în sesiune. Fiecare materie este un caiet cu data examenului și două secțiuni: „Cursuri originale” și „PDF de învățat”. PDF-urile se citesc în pagină, iar site-ul ține minte pagina la care ai rămas.

Tot codul este în `index.html`, fără pași de build. PDF-urile sunt afișate cu [pdf.js](https://mozilla.github.io/pdf.js/).

## Unde rulează

Același `index.html` merge în două locuri, cu date separate:

- **GitHub Pages sau local:** materiile și fișierele (cel mult 200 MB fiecare) se păstrează în browser, în IndexedDB. Nu se sincronizează între dispozitive; pe prima pagină există butoane pentru descărcat și încărcat o copie de siguranță.
- **Artifact pe claude.ai:** datele se păstrează în cont, prin funcțiile `db` și `assets` (cel mult 32 MB pe fișier).

Datele și fișierele personale nu ajung în acest repository.

## Publicare pe GitHub Pages

Settings → Pages → Source: „Deploy from a branch” → `main`, `/ (root)` → Save.
