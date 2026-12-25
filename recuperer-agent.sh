#!/usr/bin/env bash
# Recopie VOTRE agent dans tp1/, tp2/ et tp3/, depuis les dépôts des TP précédents clonés à côté de celui-ci.
# À lancer quand vous avez modifié l'agent, avant de reconstruire l'image : sinon l'examen porte sur l'ancienne version.
set -euo pipefail
cd "$(dirname "$0")"
TP1=${TP1:-../TP1-agent-k8s-incidents}
TP2=${TP2:-../TP2-agent-ia-mcp}
TP3=${TP3:-../TP3-agent-ia-Rag}
for f in "$TP1/agent/app/enquete.py" "$TP1/agent/requirements.txt" "$TP2/serveur/serveur.py" "$TP2/evaluation/harnais.py" "$TP3/rag/recherche.py"; do
  [ -f "$f" ] || { echo "Introuvable : $f (clonez le dépôt à côté, ou indiquez TP1=…, TP2=…, TP3=…)" >&2; exit 1; }
done
copier() { mkdir -p "$2"; cp "$1"/*.* "$2"/; echo "  $1 → $2"; }
copier "$TP1/agent/app" tp1/app
[ -d "$TP1/agent/app/optim" ] && copier "$TP1/agent/app/optim" tp1/app/optim      # les optimisations du TP7
cp "$TP1/agent/requirements.txt" tp1/requirements.txt
copier "$TP2/serveur" tp2/serveur
copier "$TP2/evaluation" tp2/evaluation
copier "$TP3/rag" tp3/rag
copier "$TP3/evaluation" tp3/evaluation
cp "$TP3/requirements.txt" tp3/requirements.txt
echo "Copié. Reconstruisez l'image avec un nouveau tag."
