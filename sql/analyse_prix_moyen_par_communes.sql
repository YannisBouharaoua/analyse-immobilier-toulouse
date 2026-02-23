SELECT 
    Commune,
    COUNT(*) as nombre_ventes,
    ROUND(AVG(CAST(REPLACE("Valeur fonciere", ',', '.') AS FLOAT)), 0) as prix_moyen,
    ROUND(AVG(CAST("Surface reelle bati" AS FLOAT)), 0) as surface_moyenne
FROM ValeursFoncieres
WHERE "Type local" = 'Maison'
AND "Code departement" = 31
AND Commune IS NOT NULL
GROUP BY Commune
ORDER BY nombre_ventes DESC
LIMIT 20;