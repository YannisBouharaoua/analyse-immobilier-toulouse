SELECT 
    SUBSTR("Date mutation", 4, 2) as mois,
    COUNT(*) as nombre_ventes,
    ROUND(AVG(CAST(REPLACE("Valeur fonciere", ',', '.') AS FLOAT)), 0) as prix_moyen
FROM ValeursFoncieres
WHERE "Type local" = 'Maison'
AND "Code departement" = 31
AND "Valeur fonciere" IS NOT NULL
GROUP BY mois
ORDER BY mois ASC;