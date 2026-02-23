SELECT 
    Commune,
    COUNT(*) as nombre_ventes,
    ROUND(AVG(CAST(REPLACE("Valeur fonciere", ',', '.') AS FLOAT) / 
    NULLIF(CAST("Surface reelle bati" AS FLOAT), 0)), 0) as prix_m2
FROM ValeursFoncieres
WHERE "Type local" = 'Maison'
AND "Code departement" = 31
AND "Surface reelle bati" > 0
AND Commune IS NOT NULL
GROUP BY Commune
HAVING nombre_ventes > 10
ORDER BY prix_m2 DESC
LIMIT 20;