# Feuerwehr-Website (Jekyll)

Statische Website für eine Feuerwehr, gebaut mit [Jekyll](https://jekyllrb.com/).
Aufbau orientiert an fwos.ch: Navbar → Hero → Informationspanels.
Hauptfarbe: RAL 3000 „Feuerrot" (`#A72920`).

## Lokal starten

Das mitgelieferte System-Ruby ist zu alt für aktuelles Jekyll. Falls noch
nicht vorhanden, Homebrew-Ruby installieren:

```bash
brew install ruby@3.4
```

**Wichtig:** Die Ruby-Gems werden bewusst **ausserhalb** dieses Ordners unter
`~/.local-gems/webseite-feuerwehr` installiert (statt in `vendor/bundle`
direkt im Projekt). Dieser Ordner liegt in `~/Documents`, welches von
OneDrive **und** kDrive synchronisiert wird — die Cloud-Sync-Clients fassen
laufend die tausenden kleinen Gem-Dateien an, was macOS' Gatekeeper-Prüfung
immer wieder neu auslöst und den Build teils minutenlang blockiert oder
komplett hängen lässt. Gems ausserhalb des synchronisierten Ordners zu
halten vermeidet das zuverlässig.

```bash
export GEM_HOME="$HOME/.local-gems/webseite-feuerwehr"
export PATH="/opt/homebrew/opt/ruby@3.4/bin:$GEM_HOME/bin:$PATH"
bundle install
bundle exec jekyll serve
```

Danach ist die Seite unter `http://localhost:4000` erreichbar. Änderungen an
Inhalten werden automatisch neu gebaut (Live-Reload).

Falls die Seite mal wieder nicht lädt oder der Build ungewöhnlich lange
hängt: Prüfen, ob zufällig noch ein alter `jekyll serve`-Prozess läuft
(`ps aux | grep jekyll`) und diesen beenden, dann neu starten.

## Neue Beiträge in VS Code anlegen

**Per Task (empfohlen):** `Ctrl+Shift+P` → „Tasks: Run Task" → **Neue Neuigkeit**
oder **Neuer Einsatz**. VS Code fragt nach Titel, Datum (leer = heute) und bei
Einsätzen nach Alarmzeit und Ort. Die Datei wird mit korrektem Namen
(`JJJJ-MM-TT-titel.md`) und Front Matter im richtigen Ordner angelegt und geöffnet.
Danach nur noch den Text schreiben, speichern, committen und auf `main` pushen.

Alternativ im Terminal:

```powershell
.\scripts\neuer-beitrag.ps1 -Typ Einsatz -Titel "Brand, Scheune" -Ort "Eich" -Zeit "14:05"
```

**Per Snippet:** Leere `.md`-Datei selbst anlegen, `neuigkeit` bzw. `einsatz`
tippen und `Tab` drücken → Front Matter wird eingefügt. Mit `bild` + `Tab` wird
ein Bild aus `assets/images/` eingebunden.

**Bilder zu einer Neuigkeit:** Fotos (`.jpg`, `.png`, `.webp`) in den Ordner
`assets/images/neuigkeiten/<Dateiname des Posts ohne .md>/` legen, z. B.
`assets/images/neuigkeiten/2026-11-21-neue-kadermitglieder/`. Sie erscheinen
automatisch als Galerie unter dem Text (alphabetisch sortiert, also z. B.
`01-gruppe.jpg`, `02-uebergabe.jpg`). Fotos vorher auf ca. 1600 px Breite
verkleinern, damit die Seite schnell lädt. Der Task „Neue Neuigkeit" legt den
Ordner automatisch an.

**Zwischentitel:** Im Text eine Zeile mit `## Titel` beginnen (Snippet
`zwischentitel`). Für Bilder direkt unter einem Zwischentitel einen
Unterordner anlegen (z. B. `.../2026-11-21-neue-kadermitglieder/offiziere/`)
und an der gewünschten Stelle `{% include galerie.html ordner="offiziere" %}`
einfügen (Snippet `galerie`).

Vorschau: `Ctrl+Shift+V` zeigt das Markdown direkt in VS Code an.

## Galerie (Impressionen)

Die Seite `/galerie/` zeigt Fotoalben. Pro Album:

1. Ordner `assets/images/galerie/<ordner>/` anlegen, z. B.
   `assets/images/galerie/2025-09-hauptuebung/`.
2. Fotos hineinlegen (vorher auf ca. 1600 px Breite verkleinern; Reihenfolge
   alphabetisch nach Dateiname).
3. In `_data/galerie.yml` einen Eintrag ergänzen (`ordner`, `titel`, optional
   `datum` und `text`). Die Alben erscheinen in der Reihenfolge der Liste,
   also das neueste zuoberst. Alben ohne Fotos werden ausgeblendet.

Ein Klick auf ein Foto öffnet es gross (Pfeiltasten blättern).

## Struktur

```
_config.yml         Site-Titel, Kontaktdaten, Notrufnummern, Navigation
_data/               (optional) weitere strukturierte Daten
_includes/           Header, Footer, <head>
_layouts/            default, page, post, einsatz, fahrzeug
_posts/               Neuigkeiten (ein Markdown-File pro Beitrag)
_einsaetze/            Einsätze (beim Bauen aus der App erzeugt, nicht im Repository)
_ausruestung/           Fahrzeuge/Material (eigene Collection)
assets/css/main.scss  Alle Styles (Sass, eine Datei)
assets/js/main.js     Mobiles Menü, Organigramm-Linien
index.html            Startseite (Hero + Informationspanels)
organisation.md        "Über uns"-Seite + Organigramm
ausruestung.md          Fuhrpark-Übersicht (listet _ausruestung/)
einsaetze.md            Einsatzübersicht (listet _einsaetze/)
neuigkeiten.md          News-Übersicht (listet _posts/)
mitglied-werden.md      Rekrutierungs-CTA + Formular
kontakt.md              Notfall-Infos, Notrufnummern, Kontaktformular
impressum.md            Impressum / Datenschutz
```

## Anpassen

1. **Eigene Angaben eintragen**: Öffne `_config.yml` und ersetze Titel,
   Gemeinden, Kennzahlen, Kontaktdaten, Notrufnummern und Navigation.
2. **Logo**: Aktuell wird ein einfaches Text-Icon (erste zwei Buchstaben von
   `short_title`) verwendet (`.brand-mark` in `_includes/header.html` /
   `footer.html`). Für ein echtes Logo `<img>`-Tag einsetzen und Datei unter
   `assets/images/` ablegen.
2. **Hero-Bild**: Pfad in `_config.yml` unter `hero_image` eintragen (leer =
   Rot-Verlauf ohne Foto). `assets/css/main.scss` setzt daraus die Variable
   `--hero-image`. Keine Inline-Styles (`style="…"`) und keine Skripte von
   fremden Servern verwenden: Die Content-Security-Policy auf fwos.ch
   blockiert beides. FullCalendar liegt deshalb unter `assets/lib/`.
3. **Neuigkeiten**: Neue Datei in `_posts/` nach dem Schema
   `YYYY-MM-DD-titel.md` mit Front Matter (`title`, `date`) anlegen.
4. **Einsätze**: werden in der App (app.fwos.ch → Einsätze) erfasst, mit
   «Auf der Webseite anzeigen». Beim Bauen holt `scripts/einsaetze_holen.py`
   sie ab und erzeugt `_einsaetze/` (nicht im Repository). Die Webseite wird
   täglich um 04:15 UTC neu gebaut; sofort geht es auf GitHub unter Actions →
   «Deploy auf VPS» → «Run workflow». Lokal vor `jekyll serve` einmal
   `python3 scripts/einsaetze_holen.py` ausführen.
5. **Ausrüstung/Fahrzeuge**: Neue Datei in `_ausruestung/` anlegen mit
   Front Matter `title`, `kategorie`, `baujahr`, `kennzeichen`, `besatzung`,
   `standort`, `order` (Sortierung in der Übersicht) und optional `image`
   (Pfad zu einem Foto unter `assets/images/fahrzeuge/`) — ohne Bild wird
   ersatzweise das `icon`-Emoji angezeigt.
6. **Formulare**: `mitglied-werden.md` und `kontakt.md` senden an
   `/formular/kontakt` bzw. `/formular/mitglied` (`formular_url` in
   `_config.yml`). Caddy leitet das an die App weiter (Repository `fwos_app`,
   `app/routes/formular_routes.py`); sie schickt die Angaben per Mail an
   `info@fwos.ch` («Antworten» geht an die Person, die das Formular ausgefüllt
   hat) und leitet auf `/danke/` weiter. Feldnamen `name`, `email`, `message`
   bzw. `telefon` und das versteckte Feld `_honey` (gegen Bots) müssen zur App
   passen. Lokal unter `jekyll serve` funktionieren die Formulare nicht.

## Deployment

Jeder Push auf `main` baut die Seite und lädt sie per rsync auf den VPS
(`.github/workflows/deploy-vps.yml`, Ziel `/var/www/fwos`). Caddy liefert sie
unter https://fwos.ch aus; die Konfiguration steht in `deploy/Caddyfile` und
muss bei Änderungen von Hand nach `/etc/caddy/Caddyfile` auf dem VPS kopiert
werden (danach `sudo systemctl reload caddy`).

Das Zugriffsprotokoll liegt mit gekürzten IP-Adressen in
`/var/log/caddy/fwos.log` und wird täglich rotiert und rund 30 Tage aufbewahrt
(so steht es auch im Impressum). Auf einem neuen Server den Ordner vorher
einmalig anlegen; ohne das SELinux-Label scheitert das Neuladen von Caddy mit
«permission denied»:

```bash
sudo install -d -o caddy -g caddy -m 750 /var/log/caddy
sudo semanage fcontext -a -t httpd_var_lib_t '/var/log/caddy(/.*)?'
sudo restorecon -Rv /var/log/caddy
```

Die Content-Security-Policy dort erlaubt nur Dateien von fwos.ch selbst:
keine `style="…"`-Attribute, keine `<script>`-Blöcke im HTML und keine
Skripte, Schriften oder Styles von CDNs. Fremde Bibliotheken unter
`assets/lib/` ablegen.

## Besucherzahlen auswerten

Ausgewertet wird das Zugriffsprotokoll von Caddy (siehe Deployment) direkt auf
dem VPS mit [GoAccess](https://goaccess.io/). Einmalig installieren:

```bash
sudo dnf install epel-release
sudo dnf install goaccess
```

Auswertung im Terminal anzeigen (beenden mit `q`):

```bash
sudo sh -c 'zcat -f /var/log/caddy/fwos*.log*' \
  | grep -v '"uri":"/kalender/' \
  | goaccess - --log-format=CADDY --ignore-crawlers
```

`grep` lässt die automatischen Abrufe der Kalender-Abos weg,
`--ignore-crawlers` bekannte Bots. Massgebend ist «Unique Visitors» pro Tag;
«Hits» zählt jede Anfrage, auch Bilder und CSS.

Die Zahlen sind eine Grössenordnung, keine exakte Zählung:

- Wegen der gekürzten IP-Adressen zählen Personen im gleichen Netz mit
  gleichem Browser als eine.
- Getarnte Bots werden mitgezählt, und wer an mehreren Tagen kommt, zählt
  jeden Tag neu.
- Die Daten beginnen am 1. Januar 2027 und reichen höchstens rund 30 Tage
  zurück. Für längere Vergleiche die Zahlen monatlich notieren.
