# Projet 8 - Pipeline de données météo (dbt)

Pipeline de transformation de données météo basé sur **dbt** et **PostgreSQL**, agrégeant des relevés provenant de plusieurs réseaux de stations (Infoclimat et Weather Underground) dans un modèle en étoile (faits / dimensions).

## Architecture

- **Base de données** : PostgreSQL (instance AWS RDS, schéma `raw` pour les données brutes au format JSON)
- **Transformation** : dbt (`project8_crd/`)
- **Conteneurisation** : Docker, image basée sur `python:3.11-slim` + `dbt-postgres`
- **Déploiement** : AWS ECS Fargate (voir `task-definition.json`)
- **Base locale de dev** : PostgreSQL via `docker-compose.yml`

## Structure du projet

```
.
├── Dockerfile              # Image dbt pour exécution en conteneur
├── docker-compose.yml      # PostgreSQL local pour le développement
├── profiles_prod.yml        # Profil de connexion dbt (production - non versionné)
├── task-definition.json    # Définition de la tâche ECS Fargate
└── project8_crd/           # Projet dbt
    ├── models/
    │   ├── staging/         # Nettoyage et typage des données brutes (JSON -> colonnes)
    │   ├── intermediate/    # Unification des sources en un schéma commun
    │   └── marts/           # Modèle en étoile final (fact / dim)
    ├── seeds/               # Référentiel statique des stations Weather Underground
    └── tests/               # Tests de qualité de données (plages de valeurs réalistes)
```

## Sources de données

Données brutes stockées en JSON dans le schéma `raw` :

- `infoclimat_raw` : relevés des stations Infoclimat (Armentières, Lille-Lesquin, Bergues, Hazebrouck)
- `wu_ichtegem_raw` : station Weather Underground d'Ichtegem
- `wu_lamadeleine_raw` : station Weather Underground de La Madeleine

## Modèles dbt

| Couche | Modèle | Description |
|---|---|---|
| staging | `stg_infoclimat`, `stg_wu_ichtegem`, `stg_wu_lamadeleine` | Extraction et typage des champs depuis le JSON brut |
| intermediate | `int_weather_observations` | Union des relevés des différentes sources dans un schéma commun |
| marts | `dim_weather_stations` | Dimension des stations météo (identifiant, position, source) |
| marts | `fact_weather_observations` | Table de faits : tous les relevés météo (température, pression, humidité, vent, précipitations...) |

## Tests de qualité de données

- `temperature_dans_plage_realiste` / `humidite_dans_plage_realiste` / `pression_dans_plage_realiste` / `vent_positif` : vérifient que les valeurs mesurées restent dans des plages physiquement plausibles
- Tests génériques `not_null`, `unique` et `relationships` définis dans `models/marts/schema.yml`

## Utilisation en local

1. Démarrer une base PostgreSQL locale :
   ```bash
   docker-compose up -d
   ```
2. Configurer un profil dbt (`profiles.yml`) pointant vers cette base.
3. Lancer le pipeline depuis `project8_crd/` :
   ```bash
   dbt run
   dbt test
   ```

## Déploiement

L'image Docker exécute `dbt run` avec le profil de production (`profiles_prod.yml`, monté dans `/root/.dbt/profiles.yml`). Elle est poussée sur Amazon ECR et exécutée comme tâche planifiée sur **ECS Fargate** (cf. `task-definition.json`).

```bash
docker build -t dbt-greenandcoop .
docker run --rm dbt-greenandcoop
```