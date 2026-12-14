-- Active: 1795077051538@@127.0.0.1@3306@moto

-- Liste par jour des motos et du livreur correspondant
SELECT
    DATE(t.date_debut) AS jour,
    m.immatriculation AS moto,
    l.nom AS livreur
FROM tournee t
JOIN moto m ON t.moto_id = m.id
JOIN livreur l ON t.livreur_id = l.id
ORDER BY jour, moto;

-- Ajouter la colonne « kilomètres effectués
SELECT
    DATE(t.date_debut) AS jour,
    m.immatriculation AS moto,
    l.nom AS livreur,
    d.km AS kilometres_effectues
FROM tournee t
JOIN moto m ON t.moto_id = m.id
JOIN livreur l ON t.livreur_id = l.id
JOIN distance d
    ON t.depot_id = d.depot_id
    AND t.zone_id = d.zone_id
ORDER BY jour, moto;

-- Ajouter les montants recette et carburant
SELECT
    DATE(t.date_debut) AS jour,
    m.immatriculation AS moto,
    l.nom AS livreur,
    d.km AS kilometres_effectues,
    t.recette AS montant_recette,
    t.carburant AS montant_carburant
FROM tournee t
JOIN moto m ON t.moto_id = m.id
JOIN livreur l ON t.livreur_id = l.id
JOIN distance d
    ON t.depot_id = d.depot_id
    AND t.zone_id = d.zone_id
ORDER BY jour, moto;

-- Total du montant bénéfice par moto
SELECT
    m.immatriculation AS moto,
    SUM(t.recette) AS total_recette,
    SUM(t.carburant) AS total_carburant,
    SUM(t.recette - t.carburant) AS benefice_total
FROM tournee t
JOIN moto m ON t.moto_id = m.id
GROUP BY m.id, m.immatriculation
ORDER BY benefice_total DESC;

SELECT
    DATE(t.date_debut) AS jour,
    SUM(t.recette) AS total_recette,
    SUM(t.carburant) AS total_carburant,
    SUM(t.recette - t.carburant) AS benefice_total
FROM tournee t
GROUP BY DATE(t.date_debut)
ORDER BY jour;

-- Tournées les plus rentables par jour
SELECT
    DATE(t.date_debut) AS jour,
    t.id AS id_tournee,
    m.immatriculation AS moto,
    l.nom AS livreur,
    t.recette,
    t.carburant,
    (t.recette - t.carburant) AS benefice
FROM tournee t
JOIN moto m ON t.moto_id = m.id
JOIN livreur l ON t.livreur_id = l.id
WHERE (t.recette - t.carburant) = (
    SELECT MAX(t2.recette - t2.carburant)
    FROM tournee t2
    WHERE DATE(t2.date_debut) = DATE(t.date_debut)
)
ORDER BY jour;

-- 5.1
SELECT m.id, m.immatriculation
FROM moto m
WHERE NOT EXISTS (
    SELECT 1 FROM panne p
    WHERE p.moto_id = m.id
      AND '2026-12-01' BETWEEN p.date_debut AND p.date_fin
);

-- 5.2 
SELECT
    DATE_FORMAT(mo.debut, '%Y-%m') AS mois,
    m.immatriculation,
    COALESCE(SUM(
        GREATEST(0, DATEDIFF(LEAST(p.date_fin, LAST_DAY(mo.debut)),
                             GREATEST(p.date_debut, mo.debut)) + 1)
    ), 0) AS jours_panne,
    ROUND(COALESCE(SUM(
        GREATEST(0, DATEDIFF(LEAST(p.date_fin, LAST_DAY(mo.debut)),
                             GREATEST(p.date_debut, mo.debut)) + 1)
    ), 0) / 25 * 100, 2) AS taux_panne_pct
FROM moto m
CROSS JOIN (
    SELECT DISTINCT DATE_FORMAT(date_debut, '%Y-%m-01') AS debut FROM panne
    UNION
    SELECT DISTINCT DATE_FORMAT(date_fin, '%Y-%m-01') FROM panne
) mo
LEFT JOIN panne p
    ON p.moto_id = m.id
   AND p.date_debut <= LAST_DAY(mo.debut)
   AND p.date_fin   >= mo.debut
GROUP BY mo.debut, m.id, m.immatriculation
ORDER BY mo.debut, m.immatriculation;   