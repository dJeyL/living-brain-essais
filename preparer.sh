#!/bin/bash
# Crée une base d'essai neuve : le squelette de la base, avec ses fiches
# fictives rangées comme de vraies fiches.
# Usage : preparer.sh <dossier neuf> [base]
# base : clone de living-brain ; par défaut ../base, à côté de ce dossier.
set -euo pipefail
[ $# -ge 1 ] && [ $# -le 2 ] || { echo "usage : $0 <dossier neuf> [base]" >&2; exit 2; }
[ ! -e "$1" ] || { echo "$1 existe déjà" >&2; exit 2; }
source_base="${2:-$(dirname "$0")/../base}"
[ -f "$source_base/outils/base.py" ] || {
  echo "pas de base dans $source_base : donner le chemin du clone de living-brain" >&2
  exit 2
}
# Sous Windows, c'est souvent « python » ; « python3 » peut y être un leurre qui échoue.
python=python3
"$python" -c '' 2>/dev/null || python=python
source_base="$(cd "$source_base" && pwd)"
mkdir -p "$1"
cd "$1"
cp -R "$source_base/." ./
rm -rf ./.git
"$python" - <<'PY'
import datetime
import re
import shutil
from pathlib import Path

# Chaque fichier d'exemple prend la place qu'il aurait dans une vraie base
# (briques/README.md compris), et chaque fiche passe pour revérifiée ce jour :
# un avertissement de péremption distrairait le modèle essayé.
aujourdhui = datetime.date.today().isoformat()
exemples = Path("exemples")
for source in sorted(exemples.rglob("*.md")):
    relatif = source.relative_to(exemples)
    if relatif == Path("README.md"):
        continue
    texte = source.read_text(encoding="utf-8").replace(" (exemple fictif)", "")
    texte = re.sub(r"^verifie_le: .*$", "verifie_le: " + aujourdhui, texte, count=1, flags=re.M)
    relatif.parent.mkdir(parents=True, exist_ok=True)
    relatif.write_text(texte, encoding="utf-8")
shutil.rmtree(exemples)
readme = Path("README.md")
texte = readme.read_text(encoding="utf-8")
readme.write_text(texte.replace("[exemples/](exemples/)", "`exemples/`"), encoding="utf-8")
PY
"$python" outils/base.py --index
git init -q -b main
git config core.hooksPath .githooks
git add -A
git -c user.name=essai -c user.email=essai@example.org commit -q -m "Base de départ"
echo "Base prête : $(pwd)"
