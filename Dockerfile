# Image des étapes du pipeline et du service d'anomalies. Construite depuis la racine du dépôt :
#   docker build --platform linux/amd64 -t $IMAGE_MLOPS .
# Elle contient le code de l'agent (tp1/), les outils du serveur MCP et l'examen (tp2/) : à reconstruire quand l'agent change
# (./recuperer-agent.sh recopie votre version depuis les dépôts des TP1 et TP2).
FROM python:3.12-slim
WORKDIR /srv
ENV PYTHONPATH=/srv AGENT_TP1=/srv PYTHONUNBUFFERED=1 MLFLOW_DISABLE_TELEMETRY=true
COPY tp1/requirements.txt req-agent.txt
COPY tp2/serveur/requirements.txt req-mcp.txt
COPY tp3/requirements.txt req-rag.txt
COPY requirements.txt req-mlops.txt
RUN pip install --no-cache-dir -r req-agent.txt -r req-mcp.txt -r req-rag.txt -r req-mlops.txt
COPY tp1/app ./app
COPY tp2/serveur ./serveur
COPY tp2/evaluation ./evaluation
COPY tp3/rag ./rag
# l'évaluation de la recherche du TP3 (hit@3) : python -m evaluation_rag.evaluer recherche
COPY tp3/evaluation ./evaluation_rag
COPY mlops ./mlops
USER 65534
ENV HOME=/tmp
EXPOSE 8080
CMD ["uvicorn", "mlops.service:app", "--host", "0.0.0.0", "--port", "8080"]
