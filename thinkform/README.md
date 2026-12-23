# ThinkForm-Mailvorlagen für Listmonk

Design: Figma „ThinkForm – Startseite Entwurf“, Seite „Newsletter“ (Knoten 652:7620).

| Datei | Wofür | Wie einspielen |
| --- | --- | --- |
| `static/email-templates/base.html` | Layout aller System-Mails (Passwort, Kampagnen-Status, Import, Datenexport, SMTP-Test) | Image-Build (siehe unten) |
| `static/email-templates/subscriber-optin.html` | Double-Opt-in-Mail „Bitte bestätigen Sie Ihre Anmeldung“ | Image-Build |
| `static/public/static/thinkform/*.png` | Icons (2×), ausgeliefert unter `https://listmonk.thinkform.studio/public/static/thinkform/…` | Image-Build |
| `static/public/templates/*.html`, `static/public/static/style.css` | Öffentliche Seiten: Opt-in-Bestätigung, Meldungen (bestätigt, abgemeldet, Fehler), Abmelden und Einstellungen, Anmeldeformular, Archiv; der Admin-Login bekommt dasselbe Aussehen | Image-Build |
| `static/public/static/thinkform/fonts`, `favicon.*` | Figtree (lokal, weil thinkform.studio keine CORS-Header schickt), Logo (`thinkform-logo.svg` für die Seiten, `thinkform-logo.png` @2x für Mails), Favicon | Image-Build |
| `i18n/de-overrides.json` → `i18n/dist/de.json` | Deutsche Texte in Sie-Form für Meldungen, Opt-in-Betreff usw.; neu erzeugen mit `python3 thinkform/i18n/build-de.py` | Image-Build + Sprache „Deutsch“ in Einstellungen → Allgemein |
| `templates/campaign.tpl` | Kampagnenvorlage „ThinkForm Newsletter“ | Admin → Kampagnen → Vorlagen → Neu, Typ „Kampagne“ |
| `templates/archive.tpl` | Öffentliche Archivansicht | Admin → Vorlagen → Neu, Typ „Kampagne“ |
| `templates/visual-newsletter.json` (erzeugt von `build-visual.py`) | Newsletter für den visuellen Editor: jeder Figma-Baustein als eigenes Element | Vorlagen → Neu → Typ „Visuell“ → im Editor „JSON importieren“, Inhalt einfügen, speichern |
| `templates/bausteine.html` | Bausteine für den Kampagneninhalt (Intro, Artikel-Teaser groß/kompakt, Trenner, Projektkapazität, Textblock, Button, Bild, Hinweis) | In die Kampagne (Format „HTML“) kopieren |
| `templates/tx-anmeldung-bestaetigt.tpl` | Willkommensmail nach Bestätigung | Admin → Vorlagen → Neu, Typ „Transaktional“; Versand per `POST /api/tx` (z. B. n8n) |
| `templates/tx-abmeldung-bestaetigt.tpl` | Bestätigung der Abmeldung | wie oben |
| `templates/tx-allgemein.tpl` | Allgemeine Transaktionsmail (ersetzt die Listmonk-Standardvorlage); Inhalte per `data`: `titel`, `text`, `icon`, `details`, `button_text`/`button_url`, `hinweis`, `grund`, `abmelden` (Beispiel im Kopf der Datei) | wie oben |

## System-Vorlagen deployen

Listmonk liest Opt-in- und System-Mails nicht aus der Datenbank, sondern aus Dateien. Die Dateien unter
`thinkform/static` überlagern die eingebauten Dateien über `--static-dir`; alles andere bleibt unverändert.

1. `docker-compose-custom.yml` (von Dokploy deployt) baut den Dienst `app` aus `thinkform/Dockerfile`
   statt `listmonk/listmonk:latest` zu ziehen. Das Dockerfile setzt `LISTMONK_static_dir` und
   `LISTMONK_i18n_dir`; der Start-Command bleibt unverändert.
2. In Listmonk unter Einstellungen → Allgemein die Sprache auf „Deutsch“ stellen (sonst bleiben Meldungen und
   Opt-in-Betreff englisch). Die Admin-Oberfläche ist dann ebenfalls deutsch.
3. In Dokploy deployen. Im Log steht dann `loading static files from: /listmonk/thinkform-static` und
   `loading i18n files from: /listmonk/thinkform-i18n`.
4. Listmonk-Update: Version im Dockerfile anheben und die überschriebenen Vorlagen mit `static/` der neuen
   Version vergleichen.

Wichtig: `base.html` muss `<!doctype html>` in den ersten 256 Bytes enthalten. Sonst verschickt Listmonk
System-Mails als Text. Der Marker steht deshalb im ersten Kommentar.

## Einschränkungen

- Betreff der Opt-in-Mail und die Meldungstexte kommen aus der Sprachdatei. Ohne Sprache „Deutsch“ bleiben sie englisch.
- Das Image ist auf v6.2.0 festgelegt. Vor einem Update die überschriebenen Vorlagen mit der neuen Version abgleichen.
- „Anmeldung bestätigt“ und „Abmeldung bestätigt“ verschickt Listmonk nicht selbst. Sie brauchen einen Auslöser,
  z. B. einen n8n-Workflow, der `POST /api/tx` mit `subscriber_email` und `template_id` aufruft.
- Das Logo ist immer ein Bild (PNG @2x, 136 × 22 px), nie Text.
- Dunkelmodus (Newsletter): Outlook (App, Web) zeigt `thinkform-logo-dark.png` (weißes „FORM“) und hält die Schrift
  im orangefarbenen Button weiß (`[data-ogsc]`-Regeln). In `campaign.tpl` hält zusätzlich ein Gmail-Trick
  (`u + .body`, Mischmodi) die Button-Schrift weiß. Gmail-Apps lassen keinen Logo-Tausch zu; die visuelle Vorlage hat
  keinen eigenen `<head>`, dort greift nur Outlook. Apple Mail bleibt hell (`color-scheme: light`).
  Das dunkle Logo muss wie das helle auf listmonk-media.thinkform.studio liegen.
- Webfonts (Figtree von thinkform.studio) laden nur Apple Mail und iOS; Gmail und Outlook zeigen die Systemschrift.

## Newsletter verschicken

**Visueller Editor (empfohlen):** Kampagne anlegen, Format „Visuell“, Vorlage „ThinkForm Newsletter (visuell)“.
Die Ausgabe aus Figma ist vorbereitet; Bausteine im Editor duplizieren, verschieben oder löschen:
Kopf, Intro, Artikel-Teaser groß (Bild, Eyebrow, Titel, Text, Link), Trenner, Artikel-Teaser kompakt (2 Spalten),
Case Study (Bild 16:9, Meta, Titel, Satz, Link), Logo-Leiste („Marken, für die ich gearbeitet habe“, 4 Logos),
Projektkapazität (dunkler Kasten), Angebot in Orange (Standard) und Gold (hochwertig), Textblock mit Signatur,
Button orange (HTML-Element: Text und Link im HTML ändern), Hinweis-Kasten, Footer.
Eyebrows, Textlinks mit Pfeil, Zeitraum-Pill, Kopf und Footer sind kleine HTML-Elemente (Text im HTML ändern).
Bilder: unter „Medien“ hochladen und im Bild-Element die URL tauschen. Standardbild in der Vorlage:
`https://listmonk-media.thinkform.studio/image.jpeg`. Kompakte Teaser haben nur eine feste Breite (112 px), damit
das Bild nicht verzerrt; quadratische Bilder werden quadratisch.
Anrede: Überschrift „Hallo {{ .Subscriber.Name }},“. Ohne Namen setzt Listmonk den Teil vor dem @ ein (info@ → „Info“).
Logo-Leiste: Überschrift plus zwei Zeilen mit je zwei Bild-Elementen (2 × 2, Spalten im Editor brechen mobil nicht um).
Logo tauschen: Bild-Element anklicken, Bild hochladen bzw. URL ändern, Breite ca. 100 px; Logos als PNG @2x,
höchstens 28 px hoch dargestellt. Für drei Logos die zweite Zeile löschen und die erste auf drei Spalten stellen.
Die Beispiel-Logos und Punkte (`logo-mercedes.png`, `logo-rewedigital.png`, `logo-stadtkoeln.png`, `logo-rhenag.png`, `status-dot-dark.png`, `status-dot-gold.png`; PNG, weil Gmail und Outlook kein SVG anzeigen) liegen in
`static/public/static/thinkform/` und müssen auf listmonk-media.thinkform.studio hochgeladen werden.
Grenzen des Editors: nur Systemschriften (keine Figtree), Überschriften nur fett/normal, keine runden Bildecken,
Footer liegt in der Karte (Hintergrund Sand), feste Innenabstände von 40 px auch mobil.

**Klicks und Öffnungen zählen:**
- Links: `@TrackLink` an die URL hängen, z. B. `https://thinkform.studio/kontakt@TrackLink`. Das gilt für Buttons,
  Bild-Links, Links in HTML-Elementen und Markdown-Links (`[Text](https://…@TrackLink)`). In der Vorlage
  sind alle Inhaltslinks schon so gesetzt; Impressum und Datenschutz bewusst nicht.
- Links im Fließtext: im Text-Element „Markdown“ einschalten. Achtung: Markdown setzt den Text in einen Absatz
  mit eigenem Abstand oben und unten, deshalb ist es in der Vorlage aus.
- Öffnungen: `{{ TrackView }}` steht unsichtbar im Footer (visuelle Kampagnen haben kein Basis-Template).
  Nicht löschen, sonst zählt Listmonk keine Öffnungen.

**Ausdrücke im Inhalt** (Text-, Überschrift-, HTML-Elemente, Betreff; Doku: listmonk.app/docs/templating):

| Ausdruck | Ergebnis |
|---|---|
| `{{ .Subscriber.FirstName }}`, `{{ .Subscriber.Name }}`, `{{ .Subscriber.Email }}` | Vorname, Name, E-Mail. Achtung: Bei Anmeldungen ohne Namen setzt Listmonk den Teil vor dem @ als Namen. |
| `{{ .Subscriber.Attribs.feld }}` | eigenes Attribut des Abonnenten |
| `{{ .Campaign.Subject }}`, `{{ .Campaign.Name }}`, `{{ .Campaign.UUID }}` | Betreff, interner Name, ID der Kampagne |
| `{{ MessageURL }}` | Ausgabe im Browser (Footer) |
| `{{ UnsubscribeURL }}` | Abmelden (Footer, Pflicht) |
| `{{ ManageURL }}` | Einstellungen/Listen verwalten (Footer) |
| `{{ ArchiveURL }}` | öffentliches Archiv aller Ausgaben (Footer; Archiv in den Einstellungen aktivieren) |
| `{{ OptinURL }}` | Bestätigungslink (nur bei Double-Opt-in-Kampagnen) |
| `{{ TrackView }}` | Zählpixel für Öffnungen |
| `https://…@TrackLink` / `{{ TrackLink "https://…" }}` | gezählter Link |
| `{{ Date "02.01.2006" }}` | Datum beim Versand (Go-Format) |
| `{{ Safe "<b>…</b>" }}` | HTML ohne Escaping |

Dazu alle Sprig-Funktionen (`upper`, `default`, `trim` …), z. B. `{{ .Subscriber.Attribs.firma | default "Ihr Team" }}`.

**HTML-Vorlage:** Kampagne mit Vorlage „ThinkForm Newsletter“ (campaign.tpl), Format „HTML“, Bausteine aus `bausteine.html`.
Näher am Figma-Design, aber ohne Editor.

## Outlook

- Tabellen-Layout, Inline-Styles, Bildgrößen als Attribute.
- Für Outlook (Word-Engine) gibt es eigene Regeln in bedingten Kommentaren: Arial statt Webfont (sonst Times),
  PNG/96 dpi, Buttons mit `mso-text-raise`/`mso-font-width`, weil Outlook `padding` an Links ignoriert.
  Wichtig: Go-Templates entfernen HTML-Kommentare, deshalb stehen sie in `{{ Safe `…` }}`.
- Runde Ecken zeigt Outlook nicht (Karte, Buttons, Kästen werden eckig). Inhalt und Farben bleiben.
- Visueller Editor: im Layout ist „Outlook“ aktiviert (Listmonk ergänzt dann eigene Outlook-Anpassungen).
- Nicht in echten Outlook-Versionen getestet; vor dem ersten Versand Testmail an ein Outlook-Postfach schicken.

## Textversion

- Kampagnen: im Kampagnen-Editor „alternative Nachricht in unformatiertem Text hinzufügen“; Listmonk erzeugt sie aus dem HTML.
  Für jede Ausgabe einschalten (hilft auch gegen Spam-Einstufung).
- Transaktionsmails: im API-Aufruf `altbody` mitschicken (z. B. aus n8n).
- System-Mails (Opt-in, Passwort): Listmonk verschickt sie nur als HTML; eine Textversion ginge nur mit Änderung am Listmonk-Code.
