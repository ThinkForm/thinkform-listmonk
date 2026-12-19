#!/usr/bin/env python3
"""Erzeugt thinkform/static-i18n/de.json: Listmonk-de.json + ThinkForm-Texte (Sie-Form) aus de-overrides.json.
Aufruf aus der Repo-Wurzel: python3 thinkform/i18n/build-de.py"""
import json, os
root = os.path.dirname(os.path.abspath(__file__))
base = json.load(open(os.path.join(root, '../../i18n/de.json'), encoding='utf-8'))
over = json.load(open(os.path.join(root, 'de-overrides.json'), encoding='utf-8'))
missing = [k for k in over if k not in base]
if missing:
    print('Hinweis, Schlüssel nicht in de.json:', ', '.join(missing))
base.update(over)
out = os.path.join(root, 'dist')
os.makedirs(out, exist_ok=True)
with open(os.path.join(out, 'de.json'), 'w', encoding='utf-8') as f:
    json.dump(base, f, ensure_ascii=False, indent=4)
    f.write('\n')
print('geschrieben:', os.path.join(out, 'de.json'))
