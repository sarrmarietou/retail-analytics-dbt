# Retail Analytics – Analyse des ventes avec dbt et DuckDB

## Présentation du projet

Ce projet consiste à concevoir un pipeline analytique de données commerciales à partir d'un jeu de données fictif de retail.

L'objectif est de transformer des données brutes en tables analytiques fiables afin de suivre la performance commerciale, analyser la rentabilité et identifier les tendances de vente.

Le projet utilise **dbt Core et DuckDB** pour construire une architecture de transformation structurée, automatisée et testée.

## Objectifs métier

- Suivre l'évolution du chiffre d'affaires et des bénéfices.
- Analyser les ventes par catégorie et par produit.
- Identifier les clients qui génèrent le plus de revenus.
- Mesurer la rentabilité et les marges commerciales.
- Construire des indicateurs destinés à alimenter des tableaux de bord décisionnels.

## Technologies utilisées

| Technologie | Utilisation |
|---|---|
| Python | Génération des données fictives |
| Faker | Création de données synthétiques |
| SQL | Transformation et analyse des données |
| dbt Core | Modélisation et orchestration des transformations |
| DuckDB | Stockage et interrogation des données |
| YAML | Configuration et tests de qualité |
| Git / GitHub | Gestion de versions et partage du projet |

## Architecture du projet

### Architecture dbt – Lineage Graph

![Architecture dbt](images/lineage.png)

Le pipeline repose sur une architecture en trois couches :

### 1. Staging

Nettoyage et standardisation des données sources :

- `stg_customers`
- `stg_products`
- `stg_orders`
- `stg_order_lines`

### 2. Intermediate

Préparation des données et jointure des commandes avec leurs lignes :

- `int_order_details`

### 3. Marts

Création de tables analytiques destinées aux besoins métier :

- `mart_sales` : détail des ventes enrichi.
- `mart_sales_summary` : indicateurs commerciaux globaux.
- `mart_sales_by_category` : analyse des ventes par catégorie.
- `mart_sales_by_month` : évolution mensuelle des ventes.
- `mart_sales_by_customer` : analyse de la performance client.
- `mart_sales_by_product` : analyse des performances produits.

## Indicateurs métier

Les modèles permettent notamment de calculer :

- Chiffre d'affaires : `total_revenue`
- Coût total : `total_cost`
- Bénéfice : `total_profit`
- Marge bénéficiaire : `profit_margin_percentage`
- Nombre de commandes : `total_orders`
- Quantités vendues : `total_quantity_sold`
- Panier moyen : `average_order_value`

Les analyses de ventes réalisées portent sur les commandes livrées.

## Qualité des données

Des tests dbt sont configurés pour contrôler la fiabilité des modèles :

- `not_null` : vérification des valeurs obligatoires.
- `unique` : contrôle de l'unicité des identifiants.
- Contrôle des clés des modèles staging et des tables analytiques.

Les tests sont définis dans les fichiers `schema.yml`.

## Structure du projet

```text
retail_analytics/
│
├── data/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   └── order_lines.csv
│
├── seeds/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   └── order_lines.csv
│
├── models/
│   ├── staging/
│   ├── intermediate/
│   └── marts/
│
├── generate_data.py
├── dbt_project.yml
└── README.md
```

## Exécution du projet

Après avoir configuré Python, l'environnement virtuel, dbt et le profil DuckDB :

```bash
# Charger les données sources
dbt seed

# Exécuter les transformations
dbt run

# Lancer les tests de qualité
dbt test

# Générer la documentation
dbt docs generate

# Afficher la documentation
dbt docs serve
```

La documentation dbt permet notamment d'explorer les modèles, leurs colonnes et leurs dépendances grâce au graphique de lineage.

## Perspectives d'évolution

- Développer des tableaux de bord interactifs avec Power BI.
- Ajouter des analyses avancées de performance commerciale.
- Enrichir les contrôles de qualité des données.
- Automatiser l'exécution du pipeline avec une intégration continue (CI/CD).

---

**Projet personnel de Data Analytics – Données entièrement fictives, à des fins de démonstration et d'apprentissage.**