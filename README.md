# Déploiement Render (backend)

Ce dossier contient la configuration pour déployer le backend FastAPI sur Render.

## Prérequis
- Un dépôt GitHub avec tout le projet MaziShark
- Un compte Render
- Un fichier NetCDF `habitat_index_H.nc` (généré par le notebook)

## Arborescence
- `render.yaml` : définition du service web Render (build/start/env)
- `.renderignore` : fichiers ignorés lors du build
- `data/` : dossier pour placer `habitat_index_H.nc` si tu veux le committer

## Variable d’environnement
- `MAZI_DATA_PATH` (définie dans `render.yaml`) : chemin vers le NetCDF
  - Par défaut: `data/habitat_index_H.nc`
  - Le backend le détecte automatiquement (sinon il tente `data/…` et la racine)

## Étapes (via GitHub)
1. Commits
   - Option A (simple): ajoute `deploy_render/data/habitat_index_H.nc` au repo (si la taille le permet)
   - Option B: ne pas committer le NetCDF et fournir l’URL de téléchargement dans un script de démarrage (à faire plus tard si besoin)
2. Push sur GitHub
3. Sur Render
   - New + Web Service → Connecter le repo
   - Render lit `deploy_render/render.yaml` automatiquement
   - Vérifier `Build Command` et `Start Command` détectés depuis `render.yaml`
   - Lancer le déploiement
4. Vérification
   - Endpoint `/health` → doit retourner `{ "status": "ok" }`
   - Endpoint `/meta` → retourne bornes lat/lon si le NetCDF est trouvé

## Commandes locales utiles (debug)
- Lancer localement en simulant Render:
  ```bash
  set MAZI_DATA_PATH=deploy_render/data/habitat_index_H.nc
  uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000
  ```
- Tester rapidement:
  - `GET http://localhost:8000/health`
  - `GET http://localhost:8000/meta`

## Notes
- Si tu ne commits pas le NetCDF, pense à une stratégie alternative (téléchargement au démarrage, stockage objet, etc.).
- Le plan Render gratuit peut dormir; pour la démo, c’est suffisant.
