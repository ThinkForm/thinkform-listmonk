{{- /*
  ThinkForm – „Anmeldung bestätigt“ (Willkommensmail). Listmonk: Vorlagen → Neu → Typ „Transaktional“.
  Design: Figma 653:7837 (Desktop) / 653:7867 (Mobile).
  Wird nicht von Listmonk selbst verschickt, sondern per API (POST /api/tx, template_id = diese Vorlage),
  Achtung: Transaktionsvorlagen kennen kein RootURL, deshalb stehen die Adressen fest drin.
  z. B. aus n8n nach der Bestätigung. Betreff in der Vorlage: „Willkommen beim ThinkForm-Newsletter“.
*/ -}}
<!doctype html>
<html lang="de" xmlns="http://www.w3.org/1999/xhtml" xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="x-apple-disable-message-reformatting">
<meta name="color-scheme" content="light">
<meta name="supported-color-schemes" content="light">
<base target="_blank">
<title>Willkommen beim ThinkForm-Newsletter</title>
{{ Safe `<!--[if mso]>
<noscript><xml><o:OfficeDocumentSettings><o:AllowPNG/><o:PixelsPerInch>96</o:PixelsPerInch></o:OfficeDocumentSettings></xml></noscript>
<style>body, table, td, p, a, span, h1, h2, h3, li { font-family: Arial, Helvetica, sans-serif !important; }</style>
<![endif]-->` }}

<style>
  @font-face { font-family: 'Figtree'; font-style: normal; font-weight: 300 900; src: url('https://thinkform.studio/fonts/figtree-variable.woff2') format('woff2'); }
  @font-face { font-family: 'Jost'; font-style: normal; font-weight: 100 900; src: url('https://thinkform.studio/fonts/jost-variable.woff2') format('woff2'); }
  body { margin: 0; padding: 0; background: #e9e3d9; }
  /* Grundstile für Text aus dem Rich-Text-Editor; die Bausteine bringen eigene Inline-Styles mit. */
  .tf-body h1, .tf-body h2 { margin: 0 0 16px; font-family: Figtree, -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif; font-size: 32px; font-weight: 500; line-height: 1.15; letter-spacing: -0.8px; color: #2d3239; }
  .tf-body h3 { margin: 0 0 8px; font-family: Figtree, -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif; font-size: 20px; font-weight: 600; line-height: 1.25; color: #2d3239; }
  .tf-body p, .tf-body li { font-family: Figtree, -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif; font-size: 17px; line-height: 1.55; color: #5f646d; }
  .tf-body p { margin: 0 0 16px; }
  .tf-body a { color: #c74200; font-weight: 600; }
  .tf-body img { max-width: 100%; height: auto; }
  @media (max-width: 600px) {
    .tf-outer { padding: 16px 12px 32px !important; }
    .tf-card { padding: 24px !important; }
    .tf-gap { padding-bottom: 32px !important; }
    .tf-headline, .tf-body h1, .tf-body h2 { font-size: 28px !important; }
    .tf-pad { padding: 24px !important; }
    .tf-btn { width: 100% !important; }
    .tf-btn a { display: block !important; }
    .tf-thumb { width: 88px !important; }
    .tf-thumb img { width: 88px !important; height: 88px !important; }
    .tf-links a { display: inline-block; margin: 0 8px 8px !important; }
  }
</style>
</head>
<body style="margin:0;padding:0;background:#e9e3d9;">
<div style="display:none;max-height:0;overflow:hidden;opacity:0;mso-hide:all;">Ihre Anmeldung ist bestätigt. Etwa einmal im Monat: KI, UX, Software- und Produktentwicklung.&#8199;&#65279;&#847;&#8199;&#65279;&#847;&#8199;&#65279;&#847;&#8199;&#65279;&#847;</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" bgcolor="#e9e3d9" style="background:#e9e3d9;">
  <tr><td align="center" class="tf-outer" style="padding:56px 16px;">
    <table role="presentation" width="640" cellpadding="0" cellspacing="0" border="0" style="width:100%;max-width:640px;">
      <tr><td bgcolor="#f8f6f2" class="tf-card" style="background:#f8f6f2;border-radius:24px;padding:48px;">
        <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
          <tr><td class="tf-gap" style="padding:0 0 40px 0;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0"><tr>
              <td align="left" style="white-space:nowrap;font-family:Jost,'Arial Black',Arial,sans-serif;font-weight:900;font-size:18px;line-height:1.2;letter-spacing:-0.9px;"><span style="color:#2d3239;">THINK</span><span style="color:#ff5500;">FORM</span></td>
              <td align="right" style="font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:12px;font-weight:500;line-height:1.35;color:#5f646d;">Newsletter</td>
            </tr></table>
          </td></tr>
          <tr><td class="tf-gap" style="padding:0 0 40px 0;">
            <table role="presentation" cellpadding="0" cellspacing="0" border="0"><tr>
              <td width="64" height="64" align="center" valign="middle" bgcolor="#fff1e9" style="width:64px;height:64px;border-radius:32px;background:#fff1e9;"><img src="https://listmonk-media.thinkform.studio/icon-mail.png" width="28" height="28" alt="" style="display:block;width:28px;height:28px;border:0;"></td>
            </tr></table>
          </td></tr>
          <tr><td style="padding:0 0 16px 0;">
            <h1 class="tf-headline" style="margin:0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:32px;font-weight:500;line-height:1.15;letter-spacing:-0.8px;color:#2d3239;">Willkommen – Ihre Anmeldung ist bestätigt.</h1>
          </td></tr>
          <tr><td class="tf-gap" style="padding:0 0 40px 0;">
            <p style="margin:0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:17px;line-height:1.55;color:#5f646d;">Ab jetzt erhalten Sie etwa einmal im Monat Einblicke zu KI, UX, Softwareentwicklung und Produktentwicklung – mit Updates zu Workshops, Coaching, Research und freien Projektfenstern. Kein Spam, jederzeit abbestellbar.</p>
          </td></tr>
          <tr><td style="padding:0 0 8px 0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:20px;font-weight:600;line-height:1.25;color:#2d3239;">Zum Einstieg</td></tr>
          <tr><td class="tf-gap" style="padding:0 0 40px 0;">
            <p style="margin:0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:17px;line-height:1.55;color:#5f646d;">Bis zur nächsten Ausgabe finden Sie alle bisherigen Artikel in den Insights.</p>
          </td></tr>
          <tr><td>
            <table role="presentation" cellpadding="0" cellspacing="0" border="0" class="tf-btn"><tr>
              <td align="center" bgcolor="#ff5500" style="border-radius:999px;background:#ff5500;">
                <a href="https://thinkform.studio/insights" style="display:inline-block;padding:16px 32px;mso-padding-alt:0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:17px;font-weight:600;line-height:20px;color:#ffffff;text-decoration:none;border-radius:999px;">{{ Safe `<!--[if mso]><i style="mso-font-width:200%;mso-text-raise:24pt;" hidden>&emsp;</i><span style="mso-text-raise:12pt;"><![endif]-->` }}Zu den Insights&nbsp;&nbsp;&nbsp;<img src="https://listmonk-media.thinkform.studio/arrow-white.png" width="20" height="20" alt="" style="display:inline-block;width:20px;height:20px;border:0;vertical-align:-4px;">{{ Safe `<!--[if mso]></span><i style="mso-font-width:200%;" hidden>&emsp;&#8203;</i><![endif]-->` }}</a>
              </td>
            </tr></table>
          </td></tr>
        </table>
      </td></tr>
      <tr><td align="center" style="padding:32px 24px 0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;">
        <p style="margin:0 0 16px 0;font-family:Jost,'Arial Black',Arial,sans-serif;font-weight:900;font-size:18px;line-height:1.2;letter-spacing:-0.9px;"><span style="color:#22252b;">THINK</span><span style="color:#ff5500;">FORM</span></p>
        <p class="tf-links" style="margin:0 0 16px 0;font-size:15px;font-weight:600;line-height:1.5;">
          <a href="https://thinkform.studio/impressum" style="color:#555961;text-decoration:underline;">Impressum</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://thinkform.studio/datenschutz" style="color:#555961;text-decoration:underline;">Datenschutz</a>
        </p>
        <p style="margin:0 0 16px 0;font-size:12px;font-weight:500;line-height:1.35;color:#555961;">Sie erhalten diese E-Mail, weil Sie sich auf thinkform.studio für den Newsletter angemeldet haben.</p>
        <p style="margin:0 0 16px 0;font-size:15px;font-weight:600;line-height:1.5;"><a href="https://listmonk.thinkform.studio/subscription/00000000-0000-0000-0000-000000000000/{{ .Subscriber.UUID }}" style="color:#22252b;text-decoration:underline;">Newsletter abbestellen</a></p>
        <p style="margin:0;font-size:12px;font-weight:500;line-height:1.35;color:#555961;">ThinkForm Studio · 75 E 3rd St, Ste 7 · Sheridan, WY 82801<br>© {{ Date "2006" }} ThinkForm LLC. Alle Rechte vorbehalten.</p>
      </td></tr>
    </table>
  </td></tr>
</table>
</body>
</html>
