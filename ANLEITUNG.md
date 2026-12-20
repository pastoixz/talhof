# Einrichtung (ca. 15 Minuten, alles kostenlos)

## 1. Supabase (Datenbank)
1. Konto auf https://supabase.com erstellen > "New project" (Region: Frankfurt oder Zürich, falls verfügbar).
2. **SQL Editor** > New query > Inhalt von `supabase.sql` einfügen > **Run**.
3. **Authentication > Users > Add user**: deine E-Mail + ein starkes Passwort anlegen ("Auto Confirm User" aktivieren).
   Unter **Authentication > Sign In / Providers** die Option "Allow new users to sign up" **ausschalten**, damit nur du dich einloggen kannst.
4. **Project Settings > API**: "Project URL" und "anon public" Key kopieren und in `config.js` eintragen.

## 2. GitHub Pages (Hosting)
1. Neues Repository auf GitHub, alle Dateien hochladen (inkl. deinem Flyer als `flyer.jpg`).
2. **Settings > Pages** > Branch `main`, Ordner `/ (root)` > Save.
3. Nach ca. 1 Minute ist die Seite unter `https://DEINNAME.github.io/REPONAME/` erreichbar.

## 3. Verwenden
- Gästeliste: `https://…/gaesteliste-x7k2q.html` (Dateiname gern selbst ändern, dann ist die URL nur dir bekannt). Zugang nur mit Login.
- Neues Essen: Flyer-Datei ersetzen (oder eine Bild-URL eintragen), in der Admin-Seite Datum, Ort, max. Gäste speichern, ggf. CSV laden und dann "Liste leeren".
- Impressum und "Über uns": Platzhalter in `impressum.html` und `ueber-uns.html` ersetzen.
- Aussehen: `style.css` (Stil von lager-kasse, Schrift Departure Mono liegt in `fonts/`).

## Hinweise
- Der Supabase-Gratis-Tarif pausiert Projekte nach 1 Woche ohne Aktivität. Bei monatlichem Betrieb im Dashboard kurz auf "Restore" klicken oder zwischendurch die Seite aufrufen.
- Die Gästeliste ist durch Login und Datenbankregeln geschützt, nicht nur durch die versteckte URL.
- Gästedaten sind personenbezogen: Impressum und kurzer Datenschutzhinweis sind in der Schweiz/EU sinnvoll.
