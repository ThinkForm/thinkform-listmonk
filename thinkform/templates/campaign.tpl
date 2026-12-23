{{- /*
  ThinkForm – Kampagnenvorlage (Listmonk: Vorlagen → Neu → Typ „Kampagne“, Inhalt dieser Datei einfügen).
  Design: Figma „ThinkForm – Startseite Entwurf“, Seite „Newsletter“, Mail – Newsletter 653:7639 / 653:7710.
  Der Inhalt der Kampagne erscheint in der Karte; fertige Bausteine liegen in bausteine.html.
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
<title>{{ .Campaign.Subject }}</title>
{{ Safe `<!--[if mso]>
<noscript><xml><o:OfficeDocumentSettings><o:AllowPNG/><o:PixelsPerInch>96</o:PixelsPerInch></o:OfficeDocumentSettings></xml></noscript>
<style>body, table, td, p, a, span, h1, h2, h3, li { font-family: Arial, Helvetica, sans-serif !important; }</style>
<![endif]-->` }}

<style>
  @font-face { font-family: 'Figtree'; font-style: normal; font-weight: 300 900; src: url('https://thinkform.studio/fonts/figtree-variable.woff2') format('woff2'); }
  body { margin: 0; padding: 0; background: #e9e3d9; }
  /* Grundstile für Text aus dem Rich-Text-Editor; die Bausteine bringen eigene Inline-Styles mit. */
  .tf-body h1, .tf-body h2 { margin: 0 0 16px; font-family: Figtree, -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif; font-size: 32px; font-weight: 500; line-height: 1.15; letter-spacing: -0.8px; color: #2d3239; }
  .tf-body h3 { margin: 0 0 8px; font-family: Figtree, -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif; font-size: 20px; font-weight: 600; line-height: 1.25; color: #2d3239; }
  .tf-body p, .tf-body li { font-family: Figtree, -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif; font-size: 17px; line-height: 1.55; color: #5f646d; }
  .tf-body p { margin: 0 0 16px; }
  .tf-body a { color: #c74200; font-weight: 600; }
  .tf-body img { max-width: 100%; height: auto; }
  /* Dunkelmodus. Outlook (App, Web) markiert umgefärbte Mails mit data-ogsc: helles Logo gegen das dunkle tauschen, Button-Schrift weiß halten. */
  [data-ogsc] .tf-logo-light { display: none !important; }
  [data-ogsc] .tf-logo-dark { display: block !important; max-height: none !important; overflow: visible !important; }
  [data-ogsc] .tf-btn-label { color: #ffffff !important; }
  /* Gmail-Apps färben ohne Hinweis um. Die doppelte Mischung hebt die Umfärbung der Button-Schrift wieder auf (nur Gmail, wegen „u + .body“). */
  u + .body .tf-blend-screen { background: #000000; mix-blend-mode: screen; }
  u + .body .tf-blend-diff { background: #000000; mix-blend-mode: difference; }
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
<body class="body" style="margin:0;padding:0;background:#e9e3d9;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" bgcolor="#e9e3d9" style="background:#e9e3d9;">
  <tr><td align="center" class="tf-outer" style="padding:56px 16px;">
    <table role="presentation" width="640" cellpadding="0" cellspacing="0" border="0" style="width:100%;max-width:640px;">
      <tr><td bgcolor="#f8f6f2" class="tf-card" style="background:#f8f6f2;border-radius:24px;padding:48px;">
        <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
          <tr><td class="tf-gap" style="padding:0 0 40px 0;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0"><tr>
              <td align="left" style="line-height:0;"><a href="https://thinkform.studio" style="display:inline-block;"><img class="tf-logo-light" src="https://listmonk-media.thinkform.studio/thinkform-logo.png" width="136" height="22" alt="ThinkForm" style="display:block;width:136px;height:22px;border:0;"><span class="tf-logo-dark" style="display:none;max-height:0;overflow:hidden;mso-hide:all;"><img src="https://listmonk-media.thinkform.studio/thinkform-logo-dark.png" width="136" height="22" alt="ThinkForm" style="display:block;width:136px;height:22px;border:0;mso-hide:all;"></span></a></td>
              <td align="right" style="font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;font-size:12px;font-weight:500;line-height:1.35;color:#5f646d;">Newsletter · {{ index (list "Januar" "Februar" "März" "April" "Mai" "Juni" "Juli" "August" "September" "Oktober" "November" "Dezember") (sub (atoi (Date "1")) 1) }} {{ Date "2006" }}</td>
            </tr></table>
          </td></tr>
          <tr><td class="tf-body">
            {{ template "content" . }}
          </td></tr>
        </table>
      </td></tr>
      <tr><td align="center" style="padding:32px 24px 0;font-family:Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif;">
        <div style="margin:0 0 16px 0;line-height:0;text-align:center;"><table role="presentation" align="center" cellpadding="0" cellspacing="0" border="0"><tr><td style="line-height:0;"><a href="https://thinkform.studio" style="display:inline-block;"><img class="tf-logo-light" src="https://listmonk-media.thinkform.studio/thinkform-logo.png" width="136" height="22" alt="ThinkForm" style="display:block;width:136px;height:22px;border:0;"><span class="tf-logo-dark" style="display:none;max-height:0;overflow:hidden;mso-hide:all;"><img src="https://listmonk-media.thinkform.studio/thinkform-logo-dark.png" width="136" height="22" alt="ThinkForm" style="display:block;width:136px;height:22px;border:0;mso-hide:all;"></span></a></td></tr></table></div>
        <p class="tf-links" style="margin:0 0 16px 0;font-size:15px;font-weight:600;line-height:1.5;">
          <a href="{{ MessageURL }}" style="color:#555961;text-decoration:underline;">Im Browser ansehen</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://thinkform.studio/impressum" style="color:#555961;text-decoration:underline;">Impressum</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://thinkform.studio/datenschutz" style="color:#555961;text-decoration:underline;">Datenschutz</a>
        </p>
        <p style="margin:0 0 16px 0;font-size:12px;font-weight:500;line-height:1.35;color:#555961;">Sie erhalten diese E-Mail, weil Sie sich auf thinkform.studio für den Newsletter angemeldet haben.</p>
        <p style="margin:0 0 16px 0;font-size:15px;font-weight:600;line-height:1.5;"><a href="{{ UnsubscribeURL }}" style="color:#22252b;text-decoration:underline;">Newsletter abbestellen</a></p>
        <p style="margin:0;font-size:12px;font-weight:500;line-height:1.35;color:#555961;">ThinkForm Studio · 75 E 3rd St, Ste 7 · Sheridan, WY 82801<br>© {{ Date "2006" }} ThinkForm LLC. Alle Rechte vorbehalten.</p>
        {{ TrackView }}
      </td></tr>
    </table>
  </td></tr>
</table>
</body>
</html>
