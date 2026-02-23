--> Analyse du Marché Immobilier — Haute-Garonne (31)

Analyse exploratoire des transactions immobilières réelles 
du département 31 à partir des données DVF (Demandes de 
Valeurs Foncières) publiées par le gouvernement français.

--> Objectifs

- Identifier les communes les plus chères du département
- Calculer le prix au m² par commune
- Analyser la saisonnalité du marché immobilier

--> Données

- **Source** : [data.gouv.fr — DVF 2025](https://www.data.gouv.fr/fr/datasets/demandes-de-valeurs-foncieres/)
- **Périmètre** : Département 31 (Haute-Garonne), S1 2025
- **Volume** : ~3 765 transactions immobilières

--> Stack technique

- **SQL / SQLite** — Requêtes d'analyse et agrégations
- **DBeaver** — Environnement d'exécution SQL

--> Résultats clés

| Commune | Prix moyen | Prix/m² |
|---|---|---|
| Toulouse | 447 868€ | 4 465€/m² |
| Ramonville St Agne | — | 5 169€/m² |
| Balma | 441 666€ | 3 779€/m² |
| Tournefeuille | 395 834€ | 3 370€/m² |

--> Structure
```
sql/
├── 01_prix_moyen_par_commune.sql
├── 02_prix_m2_par_commune.sql
└── 03_evolution_mensuelle.sql
```

-->  Prochaines étapes

- Visualisations Python (Matplotlib/Seaborn)
- Dashboard Power BI interactif
