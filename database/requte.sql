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