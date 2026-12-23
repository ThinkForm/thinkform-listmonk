#!/usr/bin/env python3
"""
Erzeugt visual-newsletter.json: die ThinkForm-Newsletter-Ausgabe (Figma 653:7639) als Dokument für den
visuellen Editor von Listmonk (Vorlagen → Neu → „Visuell“ → JSON importieren).

Jeder Figma-Baustein ist ein eigenes Element (bzw. ein Container mit Elementen), das sich im Editor
duplizieren, verschieben und löschen lässt. Wo der Editor ein Gestaltungsdetail nicht kann
(Laufweite der Eyebrows, Textlinks mit Pfeil, Wortmarke, Footer), steht ein kleines HTML-Element.

Aufruf aus der Repo-Wurzel: python3 thinkform/templates/build-visual.py
"""
import json
import os

MEDIA = 'https://listmonk-media.thinkform.studio'
F = "Figtree,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif"
# Logo immer als Bild (PNG @2x, 136 × 22 px), nie als Text.
# Im Dunkelmodus (Outlook) tauscht DARK_CSS das Logo gegen thinkform-logo-dark.png (weißes „FORM“).
LOGO_IMG = ('<a href="https://thinkform.studio" style="display:inline-block;">'
            f'<img class="tf-logo-light" src="{MEDIA}/thinkform-logo.png" width="136" height="22" alt="ThinkForm" '
            'style="display:block;width:136px;height:22px;border:0;">'
            '<span class="tf-logo-dark" style="display:none;max-height:0;overflow:hidden;mso-hide:all;">'
            f'<img src="{MEDIA}/thinkform-logo-dark.png" width="136" height="22" alt="ThinkForm" '
            'style="display:block;width:136px;height:22px;border:0;mso-hide:all;"></span></a>')
# Dunkelmodus: Outlook (App, Web) markiert umgefärbte Mails mit data-ogsc. Steht im Kopf-Element, weil der
# visuelle Editor keinen eigenen <head> hat. Gmail-Apps färben ohne Hinweis um und bieten keinen Ansatzpunkt.
DARK_CSS = ('<style>[data-ogsc] .tf-logo-light{display:none !important;}'
            '[data-ogsc] .tf-logo-dark{display:block !important;max-height:none !important;overflow:visible !important;}'
            '[data-ogsc] .tf-btn-label{color:#ffffff !important;}</style>')
IMG = f'{MEDIA}/image.jpeg'  # Standardbild für alle Bild-Elemente (im Editor pro Ausgabe tauschen)
SIDE = 40  # Innenabstand links/rechts (Figma: 48 Desktop, 24 Mobil)

C = {
    'sand': '#e9e3d9', 'paper': '#f8f6f2', 'surface': '#fdfcfa', 'text': '#2d3239', 'muted': '#5f646d',
    'footer': '#555961', 'line': '#dddbd7', 'link': '#c74200', 'accent': '#ff5500', 'tint': '#fff1e9',
    'dark': '#262a30', 'darkText': '#eceae7', 'darkMuted': '#9fa0a0', 'gold': '#c8a15a', 'onGold': '#1c1e23',
}

doc = {}
counter = [0]


def track(url):
    # Listmonk macht aus „https://…@TrackLink“ beim Versand einen gezählten Link (auch in Bildern und Buttons).
    return url if url.endswith('@TrackLink') else f'{url}@TrackLink'


def pad(top=0, bottom=0, side=SIDE, left=None, right=None):
    return {'top': top, 'bottom': bottom, 'left': side if left is None else left, 'right': side if right is None else right}


def add(block_type, data, name):
    counter[0] += 1
    bid = f'block-tf-{counter[0]:02d}-{name}'
    doc[bid] = {'type': block_type, 'data': data}
    return bid


def html(contents, p, name, bg=None):
    style = {'padding': p}
    if bg:
        style['backgroundColor'] = bg
    return add('Html', {'style': style, 'props': {'contents': contents}}, name)


def heading(text, level, p, name, color=None, weight='normal'):
    return add('Heading', {'style': {'color': color or C['text'], 'fontWeight': weight, 'padding': p},
                           'props': {'text': text, 'level': level}}, name)


def text(t, p, name, size=17, color=None, weight='normal'):
    return add('Text', {'style': {'color': color or C['muted'], 'fontSize': size, 'fontWeight': weight, 'padding': p},
                        'props': {'markdown': False, 'text': t}}, name)


def image(url, alt, href, p, name, width=None, height=None, align='left'):
    props = {'url': url, 'alt': alt, 'linkHref': track(href) if href else None, 'contentAlignment': 'middle'}
    if width:
        props['width'] = width
    if height:
        props['height'] = height
    return add('Image', {'style': {'padding': p, 'textAlign': align}, 'props': props}, name)


def button(label, url, p, name, bg, fg):
    return add('Button', {'style': {'fontSize': 17, 'fontWeight': 'bold', 'textAlign': 'left', 'padding': p},
                          'props': {'text': label, 'url': track(url), 'buttonStyle': 'pill', 'size': 'large',
                                    'buttonBackgroundColor': bg, 'buttonTextColor': fg, 'fullWidth': False}}, name)


def eyebrow(t, color=None, dot=False):
    # dot=True: orangefarbener Punkt; dot='status-dot-dark' / 'status-dot-gold': andere Farbe
    dot_file = dot if isinstance(dot, str) else 'status-dot'
    d = (f'<img src="{MEDIA}/{dot_file}.png" width="8" height="8" alt="" '
         'style="display:inline-block;width:8px;height:8px;border:0;vertical-align:1px;">&nbsp;&nbsp;') if dot else ''
    return (f'<p style="margin:0;font-family:{F};font-size:12px;font-weight:500;line-height:1.2;letter-spacing:1.7px;'
            f'text-transform:uppercase;color:{color or C["muted"]};">{d}{t}</p>')


def link(label, url):
    return (f'<p style="margin:0;font-family:{F};font-size:15px;font-weight:600;line-height:1.5;">'
            f'<a href="{track(url)}" style="color:{C["link"]};text-decoration:underline;">{label}</a>&nbsp;'
            f'<img src="{MEDIA}/arrow-link.png" width="16" height="16" alt="" '
            'style="display:inline-block;width:16px;height:16px;border:0;vertical-align:-3px;"></p>')


children = []

# Kopf: Wortmarke + Ausgabe (Monat/Jahr beim Versand)
month = ('{{ index (list "Januar" "Februar" "März" "April" "Mai" "Juni" "Juli" "August" "September" "Oktober" '
         '"November" "Dezember") (sub (atoi (Date "1")) 1) }} {{ Date "2006" }}')
children.append(html(
    DARK_CSS +
    '<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0"><tr>'
    f'<td align="left" style="line-height:0;">{LOGO_IMG}</td>'
    f'<td align="right" style="font-family:{F};font-size:12px;font-weight:500;line-height:1.35;color:{C["muted"]};">'
    f'Newsletter · {month}</td></tr></table>',
    pad(40, 32), 'kopf'))

# Intro
# Persönliche Anrede mit dem Namen des Abonnenten (ohne Namen setzt Listmonk den Teil vor dem @ ein).
children.append(heading('Hallo {{ .Subscriber.Name }},', 'h1', pad(0, 16), 'intro-anrede'))
children.append(text('schön, dass Sie dabei sind. In dieser Ausgabe geht es um Barrierefreiheit, skalierbare '
                     'Design Systems und darum, wo KI im Produktalltag wirklich hilft.', pad(0, 40), 'intro-text'))

# Artikel-Teaser groß
children.append(image(IMG, 'Beschreibung des Bildes', 'https://thinkform.studio/insights/',
                      pad(0, 16), 'teaser-bild'))
children.append(html(eyebrow('Insight · 5 Min. Lesezeit'), pad(0, 8), 'teaser-eyebrow'))
children.append(heading('Barrierefreiheit wird Pflicht: Was das BFSG für Ihre Website bedeutet', 'h3', pad(0, 8),
                        'teaser-titel', weight='bold'))
children.append(text('Seit Juni 2025 gelten neue Anforderungen. Ich zeige, welche Seiten betroffen sind und wo Sie '
                     'anfangen sollten.', pad(0, 8), 'teaser-text', size=15))
children.append(html(link('Artikel lesen', 'https://thinkform.studio/insights/'), pad(0, 24), 'teaser-link'))

# Trenner
children.append(add('Divider', {'style': {'padding': pad(8, 32)}, 'props': {'lineColor': C['line'], 'lineHeight': 1}},
                    'trenner'))


# Artikel-Teaser kompakt (2 Spalten: Bild 112 px + Text)
def compact(nr, eyebrow_text, title, img):
    left = [image(img, 'Beschreibung des Bildes', 'https://thinkform.studio/insights/', pad(0, 0, 0), f'kompakt{nr}-bild',
                  width=112)]
    right = [
        html(eyebrow(eyebrow_text), pad(0, 6, 0), f'kompakt{nr}-eyebrow'),
        heading(title, 'h3', pad(0, 6, 0), f'kompakt{nr}-titel', weight='bold'),
        html(link('Artikel lesen', 'https://thinkform.studio/insights/'), pad(0, 0, 0), f'kompakt{nr}-link'),
    ]
    return add('ColumnsContainer', {
        'style': {'padding': pad(0, 32)},
        'props': {'columnsCount': 2, 'columnsGap': 20, 'contentAlignment': 'middle', 'fixedWidths': [112, None, None],
                  'columns': [{'childrenIds': left}, {'childrenIds': right}, {'childrenIds': []}]},
    }, f'kompakt{nr}')


children.append(compact(1, 'Insight · 4 Min.', 'Design Systems skalieren: drei Lektionen aus der Praxis',
                        IMG))
children.append(compact(2, 'Insight · 6 Min.', 'KI im Produktalltag: Wo ein RAG-System wirklich hilft',
                        IMG))

# Trenner vor der Case Study
children.append(add('Divider', {'style': {'padding': pad(0, 32)}, 'props': {'lineColor': C['line'], 'lineHeight': 1}},
                    'trenner-2'))

# Case Study (Figma 1023:10520): immer genau eine pro Ausgabe. Bild 16:9, Meta, Titel, Satz, Link.
children.append(image(IMG, 'Beschreibung des Bildes',
                      'https://thinkform.studio/case-studies/', pad(0, 16), 'case-study-bild'))
children.append(html(eyebrow('Case Study · Branche', C['link']), pad(0, 6), 'case-study-meta'))
children.append(heading('Titel der Case Study', 'h3', pad(0, 6), 'case-study-titel', weight='bold'))
children.append(text('Kurzbeschreibung in einem Satz.', pad(0, 6), 'case-study-text', size=15))
children.append(html(link('Case Study ansehen', 'https://thinkform.studio/case-studies/'), pad(0, 40),
                     'case-study-link'))

# Logo-Leiste (Figma 1025:19415): Überschrift + Logos als Bild-Elemente, damit sie sich im Editor tauschen lassen
# (Bild-Element anklicken → URL / Upload). Spalten im Editor brechen auf dem Handy nicht um, deshalb 2 × 2
# (= Figma mobil): zwei Zeilen mit je zwei Spalten. Logos als PNG @2x, im Element „Breite“ ca. 100 px.
# Für drei Logos die zweite Zeile löschen und die erste auf drei Spalten stellen.
# PNG statt SVG: Gmail und Outlook zeigen SVG-Bilder nicht an. Breite = Darstellung in px (max. 100 × 28).
LOGOS = [('logo-mercedes', 'Mercedes-Benz', 100), ('logo-rewedigital', 'REWE digital', 100),
         ('logo-stadtkoeln', 'Stadt Köln', 100), ('logo-rhenag', 'rhenag', 79)]
children.append(html(
    f'<p style="margin:0;text-align:center;font-family:{F};font-size:12px;font-weight:500;line-height:1.2;'
    f'letter-spacing:1.7px;text-transform:uppercase;color:{C["muted"]};">Marken, für die ich gearbeitet habe</p>',
    pad(0, 8), 'logos-titel'))


def logo_row(nr, pair, bottom):
    cols = [{'childrenIds': [image(f'{MEDIA}/{f}.png', alt, None, pad(10, 10, 0), f'logo-{nr}-{i + 1}', width=w,
                                   align='center')]}
            for i, (f, alt, w) in enumerate(pair)]
    return add('ColumnsContainer', {
        'style': {'padding': pad(0, bottom)},
        'props': {'columnsCount': 2, 'columnsGap': 16, 'contentAlignment': 'middle',
                  'columns': cols + [{'childrenIds': []}]},
    }, f'logos-zeile{nr}')


children.append(logo_row(1, LOGOS[:2], 0))
children.append(logo_row(2, LOGOS[2:], 40))

# Projektkapazität (dunkler Kasten)
box = [
    html(eyebrow('Freie Projektkapazitäten', C['darkMuted'], dot=True), pad(0, 16, 0), 'kapazitaet-eyebrow'),
    heading('Ab Februar wieder Zeit für neue Projekte.', 'h1', pad(0, 16, 0), 'kapazitaet-headline', color=C['darkText']),
    html('<table role="presentation" cellpadding="0" cellspacing="0" border="0"><tr>'
         f'<td style="border:1px solid #6f6043;border-radius:999px;padding:8px 14px;font-family:{F};font-size:15px;'
         f'font-weight:500;line-height:1.4;color:{C["darkText"]};white-space:nowrap;">'
         f'<img src="{MEDIA}/icon-calendar.png" width="16" height="16" alt="" '
         'style="display:inline-block;width:16px;height:16px;border:0;vertical-align:-3px;">&nbsp;&nbsp;Februar – April 2027'
         '</td></tr></table>', pad(0, 16, 0), 'kapazitaet-zeitraum'),
    text('Für UX-Beratung, Produktdesign oder Frontend-Entwicklung – remote oder bei Ihnen vor Ort. Sprechen Sie mich '
         'gern frühzeitig an.', pad(0, 16, 0), 'kapazitaet-text', size=15, color=C['darkMuted']),
    button('Projekt anfragen →', 'https://thinkform.studio/kontakt', pad(0, 0, 0), 'kapazitaet-button', C['gold'], C['onGold']),
]
inner = add('Container', {'style': {'backgroundColor': C['dark'], 'borderRadius': 20, 'padding': pad(32, 32, 32)},
                          'props': {'childrenIds': box}}, 'kapazitaet-kasten')
# Äußerer Container nur für den seitlichen Abstand (Container haben im Editor keinen Außenabstand).
children.append(add('Container', {'style': {'padding': pad(0, 40)}, 'props': {'childrenIds': [inner]}}, 'kapazitaet'))


# Angebot (Figma 1027:10808): Ton Orange für Standard-Angebote, Ton Gold für hochwertige Angebote.
# Bild optional: Element im Editor löschen, wenn kein Bild gebraucht wird.
def angebot(ton, bg, img, dot, eyebrow_color, head_color, text_color, btn_bg, btn_fg):
    n = f'angebot-{ton}'
    box = [
        image(img, 'Beschreibung des Bildes', 'https://thinkform.studio/kontakt', pad(0, 16, 0), f'{n}-bild'),
        html(eyebrow('Angebot', eyebrow_color, dot=dot), pad(0, 16, 0), f'{n}-eyebrow'),
        heading('Headline des Angebots', 'h1', pad(0, 16, 0), f'{n}-headline', color=head_color),
        text('Kurzer Teaser-Text.', pad(0, 16, 0), f'{n}-text', size=15, color=text_color),
        button('Projekt anfragen →', 'https://thinkform.studio/kontakt', pad(0, 0, 0), f'{n}-button', btn_bg, btn_fg),
    ]
    inner_box = add('Container', {'style': {'backgroundColor': bg, 'borderRadius': 16, 'padding': pad(32, 32, 32)},
                                  'props': {'childrenIds': box}}, f'{n}-kasten')
    return add('Container', {'style': {'padding': pad(0, 40)}, 'props': {'childrenIds': [inner_box]}}, n)


children.append(angebot('orange', C['accent'], IMG, 'status-dot-dark', C['onGold'],
                        C['onGold'], '#2d2016', C['dark'], C['surface']))
children.append(angebot('gold', C['dark'], IMG, 'status-dot-gold', '#d4b06a',
                        C['darkText'], C['darkMuted'], C['gold'], C['onGold']))

# Textblock mit Signatur
children.append(heading('Ein Thema für die nächste Ausgabe?', 'h3', pad(0, 8), 'textblock-titel', weight='bold'))
children.append(text('Wenn Sie etwas beschäftigt, das ich aufgreifen soll, antworten Sie einfach auf diese E-Mail. '
                     'Ich lese jede Nachricht.', pad(0, 26), 'textblock-text'))
children.append(text('Oliver Kierepka', pad(0, 48), 'textblock-signatur'))

# Weitere Bausteine zum Kopieren: orangefarbener Button und Hinweis-Kasten
# Orangefarbener Button als HTML-Element: Die Schrift trägt die Klasse tf-btn-label und bleibt so im Dunkelmodus
# (Outlook) weiß. Ein Button-Element des Editors bekommt keine Klasse. Text und Link im HTML ändern.
children.append(html(
    '<table role="presentation" cellpadding="0" cellspacing="0" border="0"><tr>'
    f'<td align="center" bgcolor="{C["accent"]}" style="border-radius:999px;background:{C["accent"]};padding:16px 32px;">'
    f'<a href="{track('https://thinkform.studio/')}" class="tf-btn-label" style="font-family:{F};font-size:17px;'
    'font-weight:700;line-height:20px;color:#ffffff;text-decoration:none;">'
    '<span class="tf-btn-label" style="color:#ffffff;">Button-Text</span>&nbsp;&nbsp;&nbsp;'
    f'<img src="{MEDIA}/arrow-white.png" width="20" height="20" alt="" '
    'style="display:inline-block;width:20px;height:20px;border:0;vertical-align:-4px;"></a></td></tr></table>',
    pad(0, 40), 'button-orange'))
note = [text('Hinweistext, z. B. für Termine oder Änderungen.', pad(16, 16, 20), 'hinweis-text', size=15)]
note_box = add('Container', {'style': {'backgroundColor': C['surface'], 'borderRadius': 12, 'padding': pad(0, 0, 0)},
                             'props': {'childrenIds': note}}, 'hinweis-kasten')
children.append(add('Container', {'style': {'padding': pad(0, 48)}, 'props': {'childrenIds': [note_box]}}, 'hinweis'))

# Footer (auf Sand, wirkt wie außerhalb der Karte). Abmeldelink und Browser-Ansicht sind Pflicht.
# TrackView = Zählpixel für Öffnungen (visuelle Kampagnen haben kein Basis-Template, deshalb steht es hier).
children.append(html(
    f'<div style="text-align:center;font-family:{F};">'
    f'<div style="margin:0 0 16px 0;line-height:0;text-align:center;">'
    f'<table role="presentation" align="center" cellpadding="0" cellspacing="0" border="0"><tr><td>{LOGO_IMG}</td></tr></table></div>'
    f'<p style="margin:0 0 16px 0;font-size:15px;font-weight:600;line-height:1.5;">'
    f'<a href="{{{{ MessageURL }}}}" style="color:{C["footer"]};text-decoration:underline;">Im Browser ansehen</a>&nbsp;&nbsp;&nbsp;&nbsp;'
    f'<a href="https://thinkform.studio/impressum" style="color:{C["footer"]};text-decoration:underline;">Impressum</a>&nbsp;&nbsp;&nbsp;&nbsp;'
    f'<a href="https://thinkform.studio/datenschutz" style="color:{C["footer"]};text-decoration:underline;">Datenschutz</a></p>'
    f'<p style="margin:0 0 16px 0;font-size:12px;font-weight:500;line-height:1.35;color:{C["footer"]};">Sie erhalten diese '
    f'E-Mail, weil Sie sich auf thinkform.studio für den Newsletter angemeldet haben.</p>'
    f'<p style="margin:0 0 16px 0;font-size:15px;font-weight:600;line-height:1.5;"><a href="{{{{ UnsubscribeURL }}}}" '
    f'style="color:#22252b;text-decoration:underline;">Newsletter abbestellen</a>&nbsp;&nbsp;&nbsp;&nbsp;'
    f'<a href="{{{{ ManageURL }}}}" style="color:{C["footer"]};text-decoration:underline;">Einstellungen</a>&nbsp;&nbsp;&nbsp;&nbsp;'
    f'<a href="{{{{ ArchiveURL }}}}" style="color:{C["footer"]};text-decoration:underline;">Alle Ausgaben</a></p>'
    f'<p style="margin:0;font-size:12px;font-weight:500;line-height:1.35;color:{C["footer"]};">ThinkForm Studio · 75 E 3rd St, '
    f'Ste 7 · Sheridan, WY 82801<br>© {{{{ Date "2006" }}}} ThinkForm LLC. Alle Rechte vorbehalten.</p></div>'
    '<span style="font-size:0;line-height:0;">{{ TrackView }}</span>',
    pad(32, 40, 24), 'footer', bg=C['sand']))

doc = {'root': {'type': 'EmailLayout', 'data': {
    'backdropColor': C['sand'], 'canvasColor': C['paper'], 'textColor': C['muted'], 'borderRadius': 24,
    'fontFamily': 'MODERN_SANS', 'outlook': True, 'childrenIds': children}}, **doc}

out = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'visual-newsletter.json')
with open(out, 'w', encoding='utf-8') as f:
    json.dump(doc, f, ensure_ascii=False, indent=2)
    f.write('\n')
print('geschrieben:', out, f'({len(doc) - 1} Elemente)')
