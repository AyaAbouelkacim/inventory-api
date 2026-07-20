# Utiliser une image Python officielle légère pour réduire la surface d'attaque
FROM python:3.11-slim

# Éviter que Python ne génère des fichiers .pyc et forcer l'affichage des logs
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Définir le répertoire de travail
WORKDIR /app

# Copier uniquement le fichier de dépendances d'abord (optimise le cache Docker)
COPY requirements.txt .

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Copier le reste du code
COPY main.py .

# Créer un utilisateur non-root pour des raisons de sécurité
RUN useradd -m appuser && chown -R appuser /app
USER appuser

# Exposer le port que l'application va utiliser
EXPOSE 8000

# Commande de démarrage
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
