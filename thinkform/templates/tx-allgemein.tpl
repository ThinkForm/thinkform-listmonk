{{- /*
  ThinkForm – allgemeine Transaktionsvorlage. Listmonk: Vorlagen → Neu → Typ „Transaktional“.
  Ersetzt die Listmonk-Standardvorlage; alle Inhalte kommen per API aus .Tx.Data (POST /api/tx, z. B. aus n8n).
  Achtung: Transaktionsvorlagen kennen nur Date, L, Safe und Sprig – kein RootURL, deshalb feste Adressen.

  Felder in "data" (alle optional außer text):
    titel        Überschrift. Standard: „Hallo <Name>,“
    text         Fließtext. Absätze mit Leerzeile trennen ("\n\n").
    kontext      Kleiner Text oben rechts. Standard: „ThinkForm“
    vorschau     Vorschautext im Postfach (Preheader)
    icon         "mail" | "sparkle" | "x" – Icon im Kreis über der Überschrift
    details      Liste von {"label": "...", "wert": "..."} – Tabelle, z. B. Bestellnummer, Termin
    button_text  Text des Buttons (nur mit button_url)
    button_url   Ziel des Buttons
    hinweis      Hinweis-Kasten unter dem Button
    grund        Satz im Footer, warum die Mail kommt. Standard: „Sie erhalten diese E-Mail von ThinkForm.“
    abmelden     true = Link „Newsletter abbestellen“ im Footer

  Beispiel:
    {"subscriber_email": "…", "template_id": 5, "data": {
      "titel": "Ihr Termin ist bestätigt.", "icon": "mail",
      "text": "Danke für Ihre Buchung.\n\nIch freue mich auf das Gespräch.",
      "details": [{"label": "Termin", "wert": "12.01.2027, 10:00 Uhr"}, {"label": "Ort", "wert": "Google Meet"}],
      "button_text": "Termin ansehen", "button_url": "https://thinkform.studio/kontakt"}}
*/ -}}
{{- $d := .Tx.Data -}}
{{- $media := "https://listmonk-media.thinkform.studio" -}}
{{- $titel := default (printf "Hallo %s," .Subscriber.Name) $d.titel -}}
<!doctype html>
<html lang="de" xmlns="http://www.w3.org/1999/xhtml" xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="x-apple-disable-message-reformatting">
<meta name="color-scheme" content="light">
<meta name="supported-color-schemes" content="light">
<base target="_blank">
<title>{{ $titel }}</title>
{{ Safe `<!--[if mso]>
<noscript><xml><o:OfficeDocumentSettings><o:AllowPNG/><o:PixelsPerInch>96</o:PixelsPerInch></o:OfficeDocumentSettings></xml></noscript>
<style>body, table, td, p, a, span, h1, h2, h3, li { font-family: Arial, Helvetica, sans-serif !important; }</style>
<![endif]-->` }}

<style>
  @font-face { font-family: 'Figtree'; font-style: normal; font-weight: 300 900; src: url('https://thinkform.studio/fonts/figtree-variable.woff2') format('woff2'); }
  body { margin: 0; padding: 0; background: #e9e3d9; }
  @media (max-width: 600px) {
    .tf-outer { padding: 16px 12px 32px !important; }
    .tf-card { padding: 24px !important; }
    .tf-gap { padding-bottom: 32px !important; }
    .tf-headline { font-size: 28px !important; }
    .tf-btn { width: 100% !important; }
    .tf-btn a { display: block !important; }
    .tf-links a { display: inline-block; margin: 0 8px 8px !important; }
  }
</style>
</head>
<body style="margin:0;padding:0;background:#e9e3d9;">
{{ with $d.vorschau }}<div style="display:none;max-height:0;overflow:hidden;opacity:0;mso-hide:all;">{{ . }}&#8199;&#65279;&#847;&#8199;&#65279;&#847;&#8199;&#65279;&#847;&#8199;&#65279;&#847;</div>{{ end }}
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" bgcolor="#e9e3d9" style="background:#e9e3d9;">
  <tr><td align="center" class="tf-outer" style="padding:56px 16px;">
    <table role="presentation" width="640" cellpadding="0" cellspacing="0" border="0" style="width:100%;max-width:640px;">
      <tr><td bgcolor="#f8f6f2" class="tf-card" style="background:#f8f6f2;border-radius:24px;padding:48px;">
        <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
          <tr><td class="tf-gap" style="padding:0 0 40px 0;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0"><tr>
              <td align="left" style="line-height:0;"><a href="https://thinkform.studio" style="display:inline-block;"><img src="{{ $media }}/thinkform-logo.png" width="136" height="22" alt="ThinkForm" style="display:block;width:136px;height:22px;border:0;"></a></td>
              <td align="right" style="font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:12px;font-weight:500;line-height:1.35;color:#5f646d;">{{ default "ThinkForm" $d.kontext }}</td>
            </tr></table>
          </td></tr>
          {{- if has (toString $d.icon) (list "mail" "sparkle" "x") }}
          <tr><td class="tf-gap" style="padding:0 0 40px 0;">
            <table role="presentation" cellpadding="0" cellspacing="0" border="0"><tr>
              <td width="64" height="64" align="center" valign="middle" bgcolor="#fff1e9" style="width:64px;height:64px;border-radius:32px;background:#fff1e9;"><img src="{{ $media }}/icon-{{ $d.icon }}.png" width="28" height="28" alt="" style="display:block;width:28px;height:28px;border:0;"></td>
            </tr></table>
          </td></tr>
          {{- end }}
          <tr><td style="padding:0 0 16px 0;">
            <h1 class="tf-headline" style="margin:0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:32px;font-weight:500;line-height:1.15;letter-spacing:-0.8px;color:#2d3239;">{{ $titel }}</h1>
          </td></tr>
          <tr><td class="tf-gap" style="padding:0 0 {{ if or $d.details $d.button_url $d.hinweis }}24px{{ else }}0{{ end }} 0;">
            {{- with $d.text }}{{ range $i, $absatz := splitList "\n\n" (toString .) }}
            <p style="margin:{{ if $i }}16px{{ else }}0{{ end }} 0 0 0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:17px;line-height:1.55;color:#5f646d;">{{ range $j, $zeile := splitList "\n" $absatz }}{{ if $j }}<br>{{ end }}{{ $zeile }}{{ end }}</p>
            {{- end }}{{ end }}
          </td></tr>
          {{- with $d.details }}
          <tr><td style="padding:8px 0 {{ if or $d.button_url $d.hinweis }}32px{{ else }}0{{ end }} 0;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-top:1px solid #dddbd7;">
              {{- range . }}
              <tr>
                <td valign="top" style="padding:12px 16px 12px 0;border-bottom:1px solid #dddbd7;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:15px;font-weight:600;line-height:1.5;color:#2d3239;white-space:nowrap;">{{ .label }}</td>
                <td valign="top" style="padding:12px 0;border-bottom:1px solid #dddbd7;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:15px;line-height:1.5;color:#5f646d;">{{ .wert }}</td>
              </tr>
              {{- end }}
            </table>
          </td></tr>
          {{- end }}
          {{- if $d.button_url }}
          <tr><td style="padding:{{ if $d.details }}0{{ else }}16px{{ end }} 0 {{ if $d.hinweis }}40px{{ else }}0{{ end }} 0;">
            <table role="presentation" cellpadding="0" cellspacing="0" border="0" class="tf-btn"><tr>
              <td align="center" bgcolor="#ff5500" style="border-radius:999px;background:#ff5500;">
                <a href="{{ $d.button_url }}" style="display:inline-block;padding:16px 32px;mso-padding-alt:0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:17px;font-weight:600;line-height:20px;color:#ffffff;text-decoration:none;border-radius:999px;">{{ Safe `<!--[if mso]><i style="mso-font-width:200%;mso-text-raise:24pt;" hidden>&emsp;</i><span style="mso-text-raise:12pt;"><![endif]-->` }}{{ default "Weiter" $d.button_text }}&nbsp;&nbsp;&nbsp;<img src="{{ $media }}/arrow-white.png" width="20" height="20" alt="" style="display:inline-block;width:20px;height:20px;border:0;vertical-align:-4px;">{{ Safe `<!--[if mso]></span><i style="mso-font-width:200%;" hidden>&emsp;&#8203;</i><![endif]-->` }}</a>
              </td>
            </tr></table>
          </td></tr>
          {{- end }}
          {{- with $d.hinweis }}
          <tr><td style="padding:{{ if or $d.button_url $d.details }}0{{ else }}24px{{ end }} 0 0 0;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0"><tr>
              <td bgcolor="#fdfcfa" style="background:#fdfcfa;border-radius:12px;padding:16px 20px;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:15px;line-height:1.5;color:#5f646d;">{{ . }}</td>
            </tr></table>
          </td></tr>
          {{- end }}
        </table>
      </td></tr>
      <tr><td align="center" style="padding:32px 24px 0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;">
        <p style="margin:0 0 16px 0;line-height:0;"><a href="https://thinkform.studio" style="display:inline-block;"><img src="{{ $media }}/thinkform-logo.png" width="136" height="22" alt="ThinkForm" style="display:inline-block;width:136px;height:22px;border:0;"></a></p>
        <p class="tf-links" style="margin:0 0 16px 0;font-size:15px;font-weight:600;line-height:1.5;">
          <a href="https://thinkform.studio/impressum" style="color:#555961;text-decoration:underline;">Impressum</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://thinkform.studio/datenschutz" style="color:#555961;text-decoration:underline;">Datenschutz</a>
        </p>
        <p style="margin:0 0 16px 0;font-size:12px;font-weight:500;line-height:1.35;color:#555961;">{{ default "Sie erhalten diese E-Mail von ThinkForm." $d.grund }}</p>
        {{- if $d.abmelden }}
        <p style="margin:0 0 16px 0;font-size:15px;font-weight:600;line-height:1.5;"><a href="https://listmonk.thinkform.studio/subscription/00000000-0000-0000-0000-000000000000/{{ .Subscriber.UUID }}" style="color:#22252b;text-decoration:underline;">Newsletter abbestellen</a></p>
        {{- end }}
        <p style="margin:0;font-size:12px;font-weight:500;line-height:1.35;color:#555961;">ThinkForm Studio · 75 E 3rd St, Ste 7 · Sheridan, WY 82801<br>© {{ Date "2006" }} ThinkForm LLC. Alle Rechte vorbehalten.</p>
      </td></tr>
    </table>
  </td></tr>
</table>
</body>
</html>
