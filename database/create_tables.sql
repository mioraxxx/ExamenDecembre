CREATE DATABASE moto;
USE moto;


CREATE TABLE moto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    modele VARCHAR(50)
);

CREATE TABLE livreur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE depot (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE zone (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE distance (
    depot_id INT NOT NULL,
    zone_id INT NOT NULL,
    km DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (depot_id, zone_id),
    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (zone_id) REFERENCES zone(id)
);

CREATE TABLE tournee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    recette DECIMAL(12,2) NOT NULL DEFAULT 0,
    carburant DECIMAL(12,2) NOT NULL DEFAULT 0,
    moto_id INT NOT NULL,
    livreur_id INT NOT NULL,
    depot_id INT NOT NULL,
    zone_id INT NOT NULL,
    FOREIGN KEY (moto_id) REFERENCES moto(id),
    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
    FOREIGN KEY (depot_id, zone_id) REFERENCES distance(depot_id, zone_id),
    CHECK (date_fin > date_debut)
);

CREATE TABLE panne (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    FOREIGN KEY (moto_id) REFERENCES moto(id),
    CHECK (date_fin >= date_debut)
);

CREATE TABLE versement_minimum (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    montant DECIMAL(12,2) NOT NULL,
    date_application DATE NOT NULL,
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);

CREATE TABLE parametre_salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pct_haut DECIMAL(5,2) NOT NULL DEFAULT 25,  -- si versement >= minimum
    pct_bas  DECIMAL(5,2) NOT NULL DEFAULT 8,   -- si versement < minimum
    date_application DATE NOT NULL
);

CREATE TABLE salaire_livreur (
    id INT AUTO_INCREMENT PRIMARY KEY,

    livreur_id INT NOT NULL,
    moto_id INT NOT NULL,

    date_salaire DATE NOT NULL,

    versement DECIMAL(12,2) NOT NULL,
    minimum_applique DECIMAL(12,2) NOT NULL,

    pourcentage_applique DECIMAL(5,2) NOT NULL,

    montant_salaire DECIMAL(12,2) NOT NULL,

    date_calcul DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
    FOREIGN KEY (moto_id) REFERENCES moto(id),

    UNIQUE (livreur_id, moto_id, date_salaire)
);