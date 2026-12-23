import os
import sys
import tempfile

RACINE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path[:0] = [RACINE, os.path.join(RACINE, "tp2"), os.path.join(RACINE, "tp1")]  # mlops/, puis l'examen (TP2) et l'agent (TP1)
os.environ["AGENT_TP1"] = os.path.join(RACINE, "tp1")
os.environ.setdefault("BASE_SQLITE", tempfile.mktemp())
os.environ.setdefault("FICHIER_REGLAGES", tempfile.mktemp())
os.environ["MLFLOW_TRACKING_URI"] = "sqlite:///" + tempfile.mktemp(suffix=".db")
os.environ["MLFLOW_DISABLE_TELEMETRY"] = "true"
os.environ["CANDIDAT"] = "test"
os.chdir(tempfile.mkdtemp())      # MLflow écrit ses artefacts dans le dossier courant
