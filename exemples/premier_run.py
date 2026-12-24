"""Un premier run MLflow, à la main :   python exemples/premier_run.py http://IP_VM_OUTILS:5000 prenom-nom"""
import sys

import mlflow

mlflow.set_tracking_uri(sys.argv[1])                     # où est le serveur
mlflow.set_experiment(f"essai-{sys.argv[2]}")            # le dossier ; créé s'il n'existe pas

for limite, note in ((128, 62), (256, 88), (512, 85)):   # trois essais inventés
    with mlflow.start_run(run_name=f"limite {limite}Mi"):
        mlflow.log_param("limite_mi", limite)            # ce que j'ai choisi
        mlflow.log_metric("note", note)                  # ce que j'ai obtenu
        mlflow.set_tag("auteur", sys.argv[2])            # une étiquette pour retrouver
        mlflow.log_text(f"Essai avec {limite}Mi", "compte-rendu.txt")   # un fichier joint
print("Ouvrez MLflow : Model training, Experiments, puis votre expérience")
