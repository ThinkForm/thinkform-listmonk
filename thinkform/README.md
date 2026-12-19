# ThinkForm-Mailvorlagen für Listmonk

Design: Figma „ThinkForm – Startseite Entwurf“, Seite „Newsletter“ (Knoten 652:7620).

| Datei | Wofür | Wie einspielen |
| --- | --- | --- |
| `static/email-templates/base.html` | Layout aller System-Mails (Passwort, Kampagnen-Status, Import, Datenexport, SMTP-Test) | Image-Build (siehe unten) |
| `static/email-templates/subscriber-optin.html` | Double-Opt-in-Mail „Bitte bestätigen Sie Ihre Anmeldung“ | Image-Build |
| `static/public/static/thinkform/*.png` | Icons (2×), ausgeliefert unter `https://listmonk.thinkform.studio/public/static/thinkform/…` | Image-Build |
| `static/public/templates/*.html`, `static/public/static/style.css` | Öffentliche Seiten: Opt-in-Bestätigung, Meldungen (bestätigt, abgemeldet, Fehler), Abmelden und Einstellungen, Anmeldeformular, Archiv; der Admin-Login bekommt dasselbe Aussehen | Image-Build |
| `static/public/static/thinkform/fonts`, `favicon.*` | Figtree und Jost (lokal, weil thinkform.studio keine CORS-Header schickt), Favicon | Image-Build |
| `i18n/de-overrides.json` → `i18n/dist/de.json` | Deutsche Texte in Sie-Form für Meldungen, Opt-in-Betreff usw.; neu erzeugen mit `python3 thinkform/i18n/build-de.py` | Image-Build + Sprache „Deutsch“ in Einstellungen → Allgemein |
| `templates/campaign.tpl` | Kampagnenvorlage „ThinkForm Newsletter“ | Admin → Kampagnen → Vorlagen → Neu, Typ „Kampagne“ |
| `templates/archive.tpl` | Öffentliche Archivansicht | Admin → Vorlagen → Neu, Typ „Kampagne“ |
| `templates/bausteine.html` | Bausteine für den Kampagneninhalt (Intro, Artikel-Teaser groß/kompakt, Trenner, Projektkapazität, Textblock, Button, Bild, Hinweis) | In die Kampagne (Format „HTML“) kopieren |
| `templates/tx-anmeldung-bestaetigt.tpl` | Willkommensmail nach Bestätigung | Admin → Vorlagen → Neu, Typ „Transaktional“; Versand per `POST /api/tx` (z. B. n8n) |
| `templates/tx-abmeldung-bestaetigt.tpl` | Bestätigung der Abmeldung | wie oben |

## System-Vorlagen deployen

Listmonk liest Opt-in- und System-Mails nicht aus der Datenbank, sondern aus Dateien. Die Dateien unter
`thinkform/static` überlagern die eingebauten Dateien über `--static-dir`; alles andere bleibt unverändert.

1. In Dokploy für den Dienst `app` statt `image: listmonk/listmonk:latest` bauen:
   ```yaml
   app:
     build:
       context: .
       dockerfile: thinkform/Dockerfile
   ```
   (Dafür muss das Compose aus diesem Git-Repo kommen, nicht als Raw-Compose.)
2. Im Start-Command den letzten Aufruf ergänzen: `./listmonk --config '' --static-dir /listmonk/thinkform-static --i18n-dir /listmonk/thinkform-i18n`.
3. In Listmonk unter Einstellungen → Allgemein die Sprache auf „Deutsch“ stellen (sonst bleiben Meldungen und Opt-in-Betreff englisch). Die Admin-Oberfläche ist dann ebenfalls deutsch.
4. Deployen. Im Log steht dann `loading static files from: /listmonk/thinkform-static`.

Wichtig: `base.html` muss `<!doctype html>` in den ersten 256 Bytes enthalten. Sonst verschickt Listmonk
System-Mails als Text. Der Marker steht deshalb im ersten Kommentar.

## Einschränkungen

- Betreff der Opt-in-Mail und die Meldungstexte kommen aus der Sprachdatei. Ohne Sprache „Deutsch“ bleiben sie englisch.
- Das Image ist auf v6.2.0 festgelegt. Vor einem Update die überschriebenen Vorlagen mit der neuen Version abgleichen.
- „Anmeldung bestätigt“ und „Abmeldung bestätigt“ verschickt Listmonk nicht selbst. Sie brauchen einen Auslöser,
  z. B. einen n8n-Workflow, der `POST /api/tx` mit `subscriber_email` und `template_id` aufruft.
- Webfonts (Figtree, Jost von thinkform.studio) laden nur Apple Mail und iOS; Gmail und Outlook zeigen die Systemschrift.
