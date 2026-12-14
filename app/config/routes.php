<?php

Flight::route('GET /', function () {    
    Flight::redirect('/tournees/nouveau');
});

Flight::route('GET /tournees/nouveau', function () {
    $db = Flight::db();
    Flight::render('tournee_form', [
        'motos'    => $db->query("SELECT * FROM moto")->fetchAll(),
        'livreurs' => $db->query("SELECT * FROM livreur")->fetchAll(),
        'depots'   => $db->query("SELECT * FROM depot")->fetchAll(),
        'zones'    => $db->query("SELECT * FROM zone")->fetchAll(),
    ]);
});

Flight::route('POST /tournees', function () {
    $d = Flight::request()->data;

    if ($d->date_fin <= $d->date_debut) {
        Flight::halt(400, 'La fin doit être après le début.');
    }

    $stmt = Flight::db()->prepare(
        "INSERT INTO tournee (date_debut, date_fin, recette, carburant,
                              moto_id, livreur_id, depot_id, zone_id)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
    );
    $stmt->execute([
        $d->date_debut, $d->date_fin, $d->recette, $d->carburant,
        $d->moto_id, $d->livreur_id, $d->depot_id, $d->zone_id,
    ]);

    Flight::redirect('/tournees/nouveau');
});

Flight::route('GET /pannes/nouvelle', function () {
    Flight::render('panne_form', [
        'motos' => Flight::db()->query("SELECT * FROM moto")->fetchAll(),
    ]);
});