# TP4 — MLOps : améliorer l'agent sans le casser

**Énoncé :** ouvrir `index.html` (régénération : `python3 tp/build.py`).

```bash
git clone https://github.com/houcemdevops007/TP4-agent-ia-mlops.git
cd TP4-agent-ia-mlops
```

Prérequis : les TP1 à 3 déployés sur le cluster
([TP1-agent-k8s-incidents](https://github.com/houcemdevops007/TP1-agent-k8s-incidents),
[TP2-agent-ia-mcp](https://github.com/houcemdevops007/TP2-agent-ia-mcp),
[TP3-agent-ia-Rag](https://github.com/houcemdevops007/TP3-agent-ia-Rag)) et la VM outils (MLflow, Langfuse), installée par le
formateur avec le dossier `vm-outils/` de [tp-agent-ia-k8s](https://github.com/houcemdevops007/tp-agent-ia-k8s).

C'est toujours le même agent, `agent-ia`. Deux pipelines Argo Workflows travaillent pour lui, suivis depuis sa console (page MLOps) :

```
1. modèles × consignes + configuration en service → examen de 12 pannes (TP2) → notes dans MLflow → accord humain → agent-ia
2. mesures Prometheus → Isolation Forest → version dans MLflow → service anomalies → outil MCP detecter_anomalies → agent-ia
```

| Dossier | Contenu |
|---|---|
| `mlops/` | Étapes des pipelines : examiner une configuration, choisir la meilleure, entraîner et servir le détecteur d'anomalies |
| `exemples/` | Prise en main : un premier workflow Argo, un premier run MLflow |
| `workflows/` | WorkflowTemplates Argo `evaluation-agent` et `anomalies`, réentraînement chaque nuit |
| `variantes/` | Consignes à essayer, une par fichier |
| `manifests/` | Namespace `mlops` et droits, valeurs Helm d'Argo, service d'anomalies, applications à casser (`scenarios/`) |
| `tp1/`, `tp2/`, `tp3/` | Copies du code de l'agent, du serveur MCP avec l'examen, et de la recherche dans les runbooks |
| `recuperer-agent.sh` | Met ces copies à jour depuis vos dépôts des TP1 à 3 |
| `Dockerfile` | Image des étapes et du service d'anomalies |
| `tests/` | Pipeline testé avec un vrai MLflow local et le vrai code de l'agent ; cluster et modèle simulés |
| `tp/` | Source de l'énoncé et `build.py` qui régénère `index.html` |

Tests :

```bash
python3 -m venv .venv && . .venv/bin/activate
pip install -r requirements.txt -r tp1/requirements.txt -r tp2/serveur/requirements.txt -r tp3/requirements.txt pytest
python -m pytest -q tests
```

Khlifi Houcem — Lead DevSecOps & Cloud
