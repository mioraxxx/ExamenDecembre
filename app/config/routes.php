<?php

Flight::route('GET /', function () {
    Flight::redirect('/tournees/nouveau');
});

Flight::route('GET /tournees/nouveau', function () {
    Flight::render('tournee_form');
});