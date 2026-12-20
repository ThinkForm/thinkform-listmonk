# Listmonk mit ThinkForm-Design: System-Mails (Opt-in, Passwort, Status), öffentliche Seiten
# (Bestätigung, Abmelden, Einstellungen, Anmeldeformular, Archiv, Login), Icons, Schriften und
# deutsche Texte in Sie-Form. Die Dateien überlagern die eingebauten Listmonk-Dateien; alles andere
# bleibt wie im Original-Image.
# Build-Kontext: Repo-Wurzel, z. B. `docker build -f thinkform/Dockerfile .`
# Version fest, weil die überschriebenen Vorlagen zu dieser Listmonk-Version passen müssen.
# Bei einem Update: Vorlagen mit static/ der neuen Version vergleichen.
FROM listmonk/listmonk:v6.2.0

COPY thinkform/static /listmonk/thinkform-static
COPY thinkform/i18n/dist /listmonk/thinkform-i18n

# Entspricht --static-dir / --i18n-dir (seit v6.2.0 auch als Umgebungsvariable). Die Sprache muss in Listmonk
# auf „Deutsch“ stehen (Einstellungen → Allgemein → Sprache), sonst gelten die englischen Texte.
ENV LISTMONK_static_dir=/listmonk/thinkform-static
ENV LISTMONK_i18n_dir=/listmonk/thinkform-i18n
